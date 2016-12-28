From: "Alexey Lebedeff" <alebedev@mirantis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packer: 0.10.1 -> 0.12.1
Date: Wed, 28 Dec 2016 15:11:46 +0000
Message-ID: <21469.patch.4a6918a93b25@nixpkgs.nixlore.dev>
In-Reply-To: <21469@nixpkgs.nixlore.dev>
References: <21469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21469/commits/4a6918a93b250318db9ee2c8d16044b5b0d5e215
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update was done using new `updateScript`. Not the prettiest thing, but
it works.
---
 pkgs/development/tools/packer/default.nix | 189 +++++++++++++++++-
 pkgs/development/tools/packer/deps.nix    | 230 ++++++++++++++--------
 2 files changed, 333 insertions(+), 86 deletions(-)

diff --git a/pkgs/development/tools/packer/default.nix b/pkgs/development/tools/packer/default.nix
index 7e8e2092ceb7..57b37c4a7196 100644
--- a/pkgs/development/tools/packer/default.nix
+++ b/pkgs/development/tools/packer/default.nix
@@ -1,13 +1,17 @@
 { stdenv, lib, gox, gotools, buildGoPackage, fetchFromGitHub
-, fetchgit, fetchhg, fetchbzr, fetchsvn }:
+, fetchgit, fetchhg, fetchbzr, fetchsvn
+, writeScript, coreutils, jq, curl, git, bash, gnugrep, gnused, nix-prefetch-git, findutils, gawk
+}:
 
-stdenv.mkDerivation rec {
+let
+  deps = import ./deps.nix {
+    inherit stdenv lib gox gotools buildGoPackage fetchgit fetchhg fetchbzr fetchsvn;
+  };
+in stdenv.mkDerivation rec {
   name = "packer-${version}";
-  version = "0.10.1";
+  version = deps.version;
 
-  src = (import ./deps.nix {
-    inherit stdenv lib gox gotools buildGoPackage fetchgit fetchhg fetchbzr fetchsvn;
-  }).out;
+  src = deps.out;
 
   buildInputs = [ src.go gox gotools ];
 
@@ -40,7 +44,178 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    mv bin/* $out/bin
+    mv bin/* $out/bin # */
+  '';
+
+  passthru.updateScript = writeScript "update-packer" ''
+    #!${bash}/bin/bash
+    set -euo pipefail
+
+    PATH=${coreutils}/bin:${jq}/bin:${git}/bin:${gnugrep}/bin:${gnused}/bin:${nix-prefetch-git}/bin:${findutils}/bin:${gawk}/bin:${curl}/bin
+    GITHUB_SLUG=mitchellh/packer
+    REPO_BASE=github.com/$GITHUB_SLUG
+    REPO=https://$REPO_BASE
+
+    # Fetch the latest version from upstream git repo
+    latest_rev_and_ver() {
+      # Example ls-remote output
+      # 1fc1a7a7f1fc7058495c52f101cd3a498958781d        refs/tags/v0.9.0
+      # d7f5f0283158b0c478c20f1323203c5aa0dc13dc        refs/tags/v0.9.0^{}
+      # Function will return:
+      # 1fc1a7a7f1fc7058495c52f101cd3a498958781d        0.9.0
+      git ls-remote $REPO 'refs/tags/*' | grep -vF '^{}' | sort -k 2 --version-sort --reverse | sed -e 's,refs/tags/v,,' | head -n 1 # */
+    }
+
+    # packer lists all it's external go dependencies in vendor/vendor.json
+    # this function returns list of those dependencies as a series of line like:
+    #
+    # some.domain/some.go.path git-revision-id
+    vendor_packages_list() {
+      cat $VENDOR | jq --raw-output '.package[] | "\(.revision)\t\(.path)"' | sort
+    }
+
+    # In 0.12.1 there is different git revisions of crypto used for different go paths.
+    # This finds out the most frequently used revison
+    choose_x_crypto_revision() {
+      vendor_packages_list | grep -F 'golang.org/x/crypto' | awk '{print $1}' | sort | uniq -c | sort -nr | head -n 1 | awk '{print $2}'
+    }
+
+    # Different hacks. Currently only one that forces all crypto dependencies to use a single git revision.
+    fixup_revisions() {
+      local force_crypto=$(choose_x_crypto_revision)
+      sed -e 's,^.*\(golang.org/x/crypto/\),'$force_crypto'\t\1,'
+    }
+
+    # find all go package paths that correspond to unique git
+    # repositories. Assumption is that we can group all dependencies
+    # that reference the same git revision id, find out their common
+    # prefix, and use only this value as an `extraSrcs`.
+    vendor_packages() {
+      local last_rev=
+      local common_path=
+      local rev
+      local path
+
+      while read rev path ; do
+        if [[ $last_rev != $rev ]]; then
+          if [[ -n $last_rev ]]; then
+            echo -e "$last_rev\t$common_path" | sed -e 's,/$,,'
+          fi
+          common_path=$path
+          last_rev=$rev
+        else
+          common_path=$(printf "%s\n%s\n" "$common_path" "$path" | sed -e 'N;s/^\(.*\).*\n\1.*$/\1/')
+        fi
+      done < <(vendor_packages_list | fixup_revisions | sort)
+    }
+
+    # A collection of hacks to convert go package path to a (git repo
+    # url, new package path) pair. new package path is needed if
+    # original one is acutally pointing into some subdirectory in the
+    # git repo.
+    # TODO: Find out how 'go get' does it
+    path_to_repo() {
+      local path="$1"
+      case "$path" in
+        github.com/*) #*/
+          # Remove all but 2 first path components, add https
+          echo "$path" | sed -e 's,github.com/\([^/]\+\)/\([^/]\+\).*,https://github.com/\1/\2\tgithub.com/\1/\2,'
+          ;;
+        golang.org/x/*) #*/
+          echo "$path" | sed -e 's,golang.org/x/\([^/]\+\).*,https://go.googlesource.com/\1\tgolang.org/x/\1,'
+          ;;
+        google.golang.org/cloud)
+          echo -e "https://code.googlesource.com/gocloud\t$path"
+          ;;
+        google.golang.org/api)
+          echo -e "https://code.googlesource.com/google-api-go-client\t$path"
+          ;;
+        google.golang.org/appengine)
+          echo -e "https://github.com/golang/appengine\t$path"
+          ;;
+        gopkg.in/*)  # */
+          echo "$path" | sed -e 's,^,https://,' -e 's,$,\t'$path','
+          ;;
+        *)
+          echo "Unknown package path: $path" 1>&2
+          return 1
+        ;;
+      esac
+    }
+
+    print_header() {
+      local version=$1
+      local ref=$2
+      cat <<EOF
+    { stdenv, lib, gox, gotools, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:
+
+    buildGoPackage rec {
+      name = "packer-$version";
+      version = "$version";
+      rev = "$ref";
+
+      buildInputs = [ gox gotools ];
+
+      goPackagePath = "$REPO_BASE";
+
+    $(fetchgit_src $REPO $ref | prefix "  ")
+
+      extraSrcs = [
+    EOF
+    }
+
+    # Produces a "src = fetchgit { .. }" string for a given git repo url and revision.
+    # nix-prefetch-git output is massaged a bit to achieve desired result.
+    fetchgit_src() {
+      echo -n "src = fetchgit "
+      nix-prefetch-git "$1" "$2" | grep -vE '"(date|fetchSubmodules)":' | sed -e 's/"\([^"]\+\)": \(".*"\),/\1 = \2;/' | sed -e 's,},};,' # "
+    }
+
+    print_footer() {
+    cat <<EOF
+      ];
+    }
+    EOF
+    }
+
+    print_extra_pkg() {
+      local path=$1
+      local ref=$2
+      local repo=$3
+      echo    "{"
+      echo    "  goPackagePath = \"$path\";"
+      echo    ""
+      fetchgit_src $repo $ref | prefix "  "
+      echo "}"
+    }
+
+    # prepend given prefix to every line of its input. Used for pretty-printing.
+    prefix() {
+      sed -r -e "s/^/$1/" -e 's/^\s+$//'
+    }
+
+    read latest_rev latest_ver < <(latest_rev_and_ver)
+
+    if [[ $latest_ver == ${version} ]]; then
+      exit 0
+    fi
+
+    echo "Upgrading from ${version} to $latest_ver"
+    VENDOR=$(mktemp)
+    trap "rm -rf $VENDOR" EXIT
+    curl https://raw.githubusercontent.com/$GITHUB_SLUG/v$latest_ver/vendor/vendor.json -o $VENDOR
+
+    OUT=pkgs/development/tools/packer/deps.nix
+
+    print_header $latest_ver $latest_rev > $OUT
+
+    while read pkg_ref pkg_path ; do
+      read repo new_path < <(path_to_repo $pkg_path)
+      echo $pkg_path '->' $new_path '=' $repo
+      print_extra_pkg $new_path $pkg_ref $repo | prefix "    " >> $OUT
+    done < <(vendor_packages | sort -k 2)
+
+    print_footer >> $OUT
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/tools/packer/deps.nix b/pkgs/development/tools/packer/deps.nix
index 25098219ea28..27ea428b692b 100644
--- a/pkgs/development/tools/packer/deps.nix
+++ b/pkgs/development/tools/packer/deps.nix
@@ -1,28 +1,55 @@
 { stdenv, lib, gox, gotools, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:
 
 buildGoPackage rec {
-  name = "packer-${version}";
-  version = "20160507-${stdenv.lib.strings.substring 0 7 rev}";
-  rev = "4e5f65131b5491ab44ff8aa0626abe4a85597ac0";
+  name = "packer-0.12.1";
+  version = "0.12.1";
+  rev = "002e678f09aa9ba3930ec21ce37a30648ee7910e";
 
   buildInputs = [ gox gotools ];
-  
+
   goPackagePath = "github.com/mitchellh/packer";
 
   src = fetchgit {
-    inherit rev;
     url = "https://github.com/mitchellh/packer";
-    sha256 = "1a61f022h4ygnkp1lyr7vhq5w32a3f061dymgkqmz4c3b8fzcc10";
+    rev = "002e678f09aa9ba3930ec21ce37a30648ee7910e";
+    sha256 = "05wd8xf4nahpg96wzligk5av10p0xd2msnb3imk67qgbffrlvmvi";
   };
 
   extraSrcs = [
     {
-      goPackagePath = "github.com/ActiveState/tail";
+      goPackagePath = "github.com/1and1/oneandone-cloudserver-sdk-go";
+
+      src = fetchgit {
+        url = "https://github.com/1and1/oneandone-cloudserver-sdk-go";
+        rev = "5678f03fc801525df794f953aa82f5ad7555a2ef";
+        sha256 = "0280l44jkib5xd3xfy8spibxdm4wpghd1xz9kxbf8k8fr0dqb1ry";
+      };
+    }
+    {
+      goPackagePath = "github.com/approvals/go-approval-tests";
+
+      src = fetchgit {
+        url = "https://github.com/approvals/go-approval-tests";
+        rev = "ad96e53bea43a905c17beeb983a0f9ce087dc48d";
+        sha256 = "05jncnjmrymx456lk70fn3yk5c9mq19jmjsm3kza6khyhf9yxpyy";
+      };
+    }
+    {
+      goPackagePath = "github.com/armon/go-radix";
+
+      src = fetchgit {
+        url = "https://github.com/armon/go-radix";
+        rev = "4239b77079c7b5d1243b7b4736304ce8ddb6f0f2";
+        sha256 = "0rn45qxi1jlapb0nwa05xbr3g9q9ni3hv6x1pfnh0xdjs08mxsj8";
+      };
+    }
+    {
+      goPackagePath = "github.com/aws/aws-sdk-go";
 
       src = fetchgit {
-        url = "https://github.com/ActiveState/tail";
-        rev = "1a0242e795eeefe54261ff308dc685f7d29cc58c";
-        sha256 = "0hhr2962xmbqzbf2p79xfrzbmjm33h61fj5zlazj7a55bwxn688d";
+        url = "https://github.com/aws/aws-sdk-go";
+        rev = "6ac30507cca29249f4d49af45a8efc98b84088ee";
+        sha256 = "08pwzjsfqphalgzlr2m710hkznxigfs6djkqbyn12agj1jph47j5";
       };
     }
     {
@@ -30,8 +57,8 @@ buildGoPackage rec {
 
       src = fetchgit {
         url = "https://github.com/Azure/azure-sdk-for-go";
-        rev = "a1883f7b98346e4908a6c25230c95a8a3026a10c";
-        sha256 = "0pxqi0b8qwcc687si3zh6w1d594rxd6kn2wzx23clbp2nc5w3wf4";
+        rev = "902d95d9f311ae585ee98cfd18f418b467d60d5a";
+        sha256 = "0n4pljvm7gvdv5qs30hgyyfx5bx48gaaxqjnx7vsdwk8r3mznhww";
       };
     }
     {
@@ -39,8 +66,8 @@ buildGoPackage rec {
 
       src = fetchgit {
         url = "https://github.com/Azure/go-autorest";
-        rev = "b01ec2b60f95678fa759f796bac3c6b9bceaead4";
-        sha256 = "1vqwy4m26ps5lmp066zgiz04s7r2dwa832zjlfmpgha7id16pa0c";
+        rev = "6f40a8acfe03270d792cb8155e2942c09d7cff95";
+        sha256 = "15i20rs5d8dvii2wq6ij2ljpgllv1rabkkjchf0s0ayviz2mcslq";
       };
     }
     {
@@ -53,30 +80,30 @@ buildGoPackage rec {
       };
     }
     {
-      goPackagePath = "github.com/armon/go-radix";
+      goPackagePath = "github.com/bgentry/speakeasy";
 
       src = fetchgit {
-        url = "https://github.com/armon/go-radix";
-        rev = "4239b77079c7b5d1243b7b4736304ce8ddb6f0f2";
-        sha256 = "0md8li1gv4ji4vr63cfa2bcmslba94dzw6awzn5ndnpmdb7np6vh";
+        url = "https://github.com/bgentry/speakeasy";
+        rev = "36e9cfdd690967f4f690c6edcc9ffacd006014a0";
+        sha256 = "1gv69wvy17ggaydr3xdnnc0amys70wcmjhjj1xz2bj0kxi7yf8yf";
       };
     }
     {
-      goPackagePath = "github.com/aws/aws-sdk-go";
+      goPackagePath = "github.com/biogo/hts";
 
       src = fetchgit {
-        url = "https://github.com/aws/aws-sdk-go";
-        rev = "8041be5461786460d86b4358305fbdf32d37cfb2";
-        sha256 = "06ilyl1z5mn6i0afd8ila4lr2vwqdgq5zby8v4v2g3dd39qi6jq2";
+        url = "https://github.com/biogo/hts";
+        rev = "50da7d4131a3b5c9d063932461cab4d1fafb20b0";
+        sha256 = "15mfvwddigrcdxqmqrma8fx0glp96fvlk0q0vcwhbl50i3517vnw";
       };
     }
     {
-      goPackagePath = "github.com/bgentry/speakeasy";
+      goPackagePath = "github.com/davecgh/go-spew";
 
       src = fetchgit {
-        url = "https://github.com/bgentry/speakeasy";
-        rev = "36e9cfdd690967f4f690c6edcc9ffacd006014a0";
-        sha256 = "0grr82p10dk51l082xaqkpq3izj5bhby3l15gj866kngybfb4nzr";
+        url = "https://github.com/davecgh/go-spew";
+        rev = "6d212800a42e8ab5c146b8ace3490ee17e5225f9";
+        sha256 = "01i0n1s4j7khb7n6mz2wymniz37q0vbzkgfv7rbi6p9hpg227q93";
       };
     }
     {
@@ -84,8 +111,8 @@ buildGoPackage rec {
 
       src = fetchgit {
         url = "https://github.com/dgrijalva/jwt-go";
-        rev = "f2193411bd642f7db03249fd79d5292c9b34916a";
-        sha256 = "0nkzn8i5f7x3wyi7mhhj9vpdbkdjvrb9hhrw0fqy6vcghia6dhrj";
+        rev = "d2709f9f1f31ebcda9651b03077758c1f3a0018c";
+        sha256 = "02zhyimshzfzp3by2lggm2z382j4pvbrbcxx9p1wqmmmwy5yz182";
       };
     }
     {
@@ -121,7 +148,16 @@ buildGoPackage rec {
       src = fetchgit {
         url = "https://github.com/go-ini/ini";
         rev = "afbd495e5aaea13597b5e14fe514ddeaa4d76fc3";
-        sha256 = "0dl5ibrrq2i887i0bf8a9m887rhnpgv6wmwyc1sj8a75c0yd02da";
+        sha256 = "0xi8zr9qw38sdbv95c2ip31yczbm4axdvmj3ljyivn9xh2nbxfia";
+      };
+    }
+    {
+      goPackagePath = "github.com/golang/protobuf";
+
+      src = fetchgit {
+        url = "https://github.com/golang/protobuf";
+        rev = "b982704f8bb716bb608144408cff30e15fbde841";
+        sha256 = "0wm0kqsibk7g4rvn86mlm1d8h220hbz8xrdx4k0jxrzsz86jjbdp";
       };
     }
     {
@@ -130,7 +166,25 @@ buildGoPackage rec {
       src = fetchgit {
         url = "https://github.com/google/go-querystring";
         rev = "2a60fc2ba6c19de80291203597d752e9ba58e4c0";
-        sha256 = "117211606pv0p3p4cblpnirrrassprrvvcq2svwpplsq5vff1rka";
+        sha256 = "0raf6r3dd8rxxppzrbhp1y6k5csgfkfs7b0jylj65sbg0hbzxvbr";
+      };
+    }
+    {
+      goPackagePath = "github.com/google/shlex";
+
+      src = fetchgit {
+        url = "https://github.com/google/shlex";
+        rev = "6f45313302b9c56850fc17f99e40caebce98c716";
+        sha256 = "0ybz1w3hndma8myq3pxan36533hy9f4w598hsv4hnj21l4br8jpx";
+      };
+    }
+    {
+      goPackagePath = "github.com/gophercloud/gophercloud";
+
+      src = fetchgit {
+        url = "https://github.com/gophercloud/gophercloud";
+        rev = "d5eda9707e146108e4d424062b602fd97a71c2e6";
+        sha256 = "04lllgh52x4s2j6sp4fql927cd3pf9klhi8lfkralg0fpd1rhmqw";
       };
     }
     {
@@ -138,8 +192,8 @@ buildGoPackage rec {
 
       src = fetchgit {
         url = "https://github.com/hashicorp/atlas-go";
-        rev = "95fa852edca41c06c4ce526af4bb7dec4eaad434";
-        sha256 = "002lpvxi6my8dk4d4ks091ad66bj6rnz4xchbzpqwvp7n8097aqz";
+        rev = "1792bd8de119ba49b17fd8d3c3c1f488ec613e62";
+        sha256 = "1anh89y9413sl0yazg5l0q3y3prqvzydr8qwmdysc2cs62p1k71d";
       };
     }
     {
@@ -187,6 +241,15 @@ buildGoPackage rec {
         sha256 = "1a81fcm1i0ji2iva0dcimiichgwpbcb7lx0vyaks87zj5wf04qy9";
       };
     }
+    {
+      goPackagePath = "github.com/hashicorp/go-uuid";
+
+      src = fetchgit {
+        url = "https://github.com/hashicorp/go-uuid";
+        rev = "73d19cdc2bf00788cc25f7d5fd74347d48ada9ac";
+        sha256 = "0myc3pcdafilcvj0k82q8axf4m2s5205ligg6kc70g1xfh0lz6lq";
+      };
+    }
     {
       goPackagePath = "github.com/hashicorp/go-version";
 
@@ -202,16 +265,7 @@ buildGoPackage rec {
       src = fetchgit {
         url = "https://github.com/hashicorp/yamux";
         rev = "df949784da9ed028ee76df44652e42d37a09d7e4";
-        sha256 = "080bmbdaq88ri2pn63mcjc4kq2y2sy1742ypqfgrvwssa1ynvnhy";
-      };
-    }
-    {
-      goPackagePath = "github.com/hpcloud/tail";
-
-      src = fetchgit {
-        url = "https://github.com/hpcloud/tail";
-        rev = "1a0242e795eeefe54261ff308dc685f7d29cc58c";
-        sha256 = "0hhr2962xmbqzbf2p79xfrzbmjm33h61fj5zlazj7a55bwxn688d";
+        sha256 = "0mavyqm3wvxpbiyap79vh3j4yksfy4g7p3vwyr7ha5kcav1918x4";
       };
     }
     {
@@ -220,7 +274,7 @@ buildGoPackage rec {
       src = fetchgit {
         url = "https://github.com/jmespath/go-jmespath";
         rev = "c01cf91b011868172fdcd9f41838e80c9d716264";
-        sha256 = "0lp2m33a6x2pjbv5xlbbcr48qri32s84hcgm3xmgvmrx6zyi74zg";
+        sha256 = "0gfrqwl648qngp77g8m1g9g7difggq2cac4ydjw9bpx4bd7mw1rw";
       };
     }
     {
@@ -238,7 +292,7 @@ buildGoPackage rec {
       src = fetchgit {
         url = "https://github.com/klauspost/compress";
         rev = "f86d2e6d8a77c6a2c4e42a87ded21c6422f7557e";
-        sha256 = "17f9zxrs2k8q5kghppjnbn0xzl3i4fgl4852kj8cg94b51s5ll9f";
+        sha256 = "0z4i47w841wzvlij9rsz9667a8d37milqwl2kfhmfz754yx7sgzd";
       };
     }
     {
@@ -247,7 +301,7 @@ buildGoPackage rec {
       src = fetchgit {
         url = "https://github.com/klauspost/cpuid";
         rev = "349c675778172472f5e8f3a3e0fe187e302e5a10";
-        sha256 = "1y7gqpcpcb29ws77328vfm30s8nsrbxyylfpb8ksb8wwg062yv6v";
+        sha256 = "1s8baj42k66ny77qkm3n06kwayk4srwf4b9ss42612f3h86ka5i2";
       };
     }
     {
@@ -256,7 +310,7 @@ buildGoPackage rec {
       src = fetchgit {
         url = "https://github.com/klauspost/crc32";
         rev = "999f3125931f6557b991b2f8472172bdfa578d38";
-        sha256 = "1sxnq3i7wvcdqx0l91jc04nf5584ym8dxzkz3xvivm8p7kz2xjns";
+        sha256 = "00ws3hrszxdnyj0cjk9b8b44xc8x5hizm0h22x6m3bb4c5b487wv";
       };
     }
     {
@@ -265,7 +319,7 @@ buildGoPackage rec {
       src = fetchgit {
         url = "https://github.com/klauspost/pgzip";
         rev = "47f36e165cecae5382ecf1ec28ebf7d4679e307d";
-        sha256 = "00jcx3pdwxi4r2l3m4b8jb17b2srckz488cmjvd1vqkr85a0jp2x";
+        sha256 = "1bfka02xrhp4fg9pz2v4ppxa46b59bwy5n88c7hbbxqxm8z30yca";
       };
     }
     {
@@ -291,8 +345,8 @@ buildGoPackage rec {
 
       src = fetchgit {
         url = "https://github.com/masterzen/winrm";
-        rev = "54ea5d01478cfc2afccec1504bd0dfcd8c260cfa";
-        sha256 = "1d4khg7c4vw645id0x301zkgidm4ah6nkmiq52j8wsivi85yhn66";
+        rev = "ef3efbb97f99fc204bd9c7edf778a0dbd9781baf";
+        sha256 = "0p9r21qkvpcfqnhqs8hs7jgp9xr70830ag4m5fjdpld07g1f95yx";
       };
     }
     {
@@ -327,8 +381,8 @@ buildGoPackage rec {
 
       src = fetchgit {
         url = "https://github.com/mitchellh/go-fs";
-        rev = "a34c1b9334e86165685a9449b782f20465eb8c69";
-        sha256 = "11sy85p77ffmavpiichzybrfvjm1ilsi4clx98n3363arksavs5i";
+        rev = "7bae45d9a684750e82b97ff320c82556614e621b";
+        sha256 = "073bahchz9irlx5was1r5780z4849kvh9dly6s64d7dihnfm53zj";
       };
     }
     {
@@ -409,7 +463,7 @@ buildGoPackage rec {
       src = fetchgit {
         url = "https://github.com/nu7hatch/gouuid";
         rev = "179d4d0c4d8d407a32af483c2354df1d2c91e6c3";
-        sha256 = "175alsrjb2a1qzwp1l323vwwpirzaj95yfqqfi780698myhpb52k";
+        sha256 = "1isyfix5w1wm26y3a15ha3nnpsxqaxz5ngq06hnh6c6y0inl2fwj";
       };
     }
     {
@@ -417,8 +471,8 @@ buildGoPackage rec {
 
       src = fetchgit {
         url = "https://github.com/packer-community/winrmcp";
-        rev = "f1bcf36a69fa2945e65dd099eee11b560fbd3346";
-        sha256 = "0pj5gfbmx507lp1w3gfn23x0rn0x5rih9nqij9g8d9c4m1sx3275";
+        rev = "7f50d16167d327698b91ccd5363d8691865e2580";
+        sha256 = "0rfqaf3ww17rvv1amqx6hiajgmj8bcisz4xczdm0r5a5nffy5xh7";
       };
     }
     {
@@ -445,16 +499,16 @@ buildGoPackage rec {
       src = fetchgit {
         url = "https://github.com/pkg/sftp";
         rev = "e84cc8c755ca39b7b64f510fe1fffc1b51f210a5";
-        sha256 = "0v6g9j9pnkqz72x5409y8gd8ycniziydvsjb4298dkd21d3b94dg";
+        sha256 = "1gkmk60lskyrn5751rgb9pxn41wi7y29wsn8psrfb16bg4flcvrq";
       };
     }
     {
-      goPackagePath = "github.com/rackspace/gophercloud";
+      goPackagePath = "github.com/pmezard/go-difflib";
 
       src = fetchgit {
-        url = "https://github.com/rackspace/gophercloud";
-        rev = "53d1dc4400e1ebcd37a0e01d8c1fe2f4db3b99d2";
-        sha256 = "0rdyljj395k1w7xnxw1i76w29fgl517mvs7bsqll35lss2gbhan2";
+        url = "https://github.com/pmezard/go-difflib";
+        rev = "792786c7400a136282c1664665ae0a8db921c6c2";
+        sha256 = "0c1cn55m4rypmscgf0rrb88pn58j3ysvc2d0432dp3c6fqg6cnzw";
       };
     }
     {
@@ -466,13 +520,22 @@ buildGoPackage rec {
         sha256 = "0lw8k39s7hab737rn4nngpbsganrniiv7px6g41l6f6vci1skyn2";
       };
     }
+    {
+      goPackagePath = "github.com/stretchr/testify";
+
+      src = fetchgit {
+        url = "https://github.com/stretchr/testify";
+        rev = "976c720a22c8eb4eb6a0b4348ad85ad12491a506";
+        sha256 = "0a2gxvqzacrj9k8h022zhr8fchhn9afc6a511m07j71dzw9g4y3m";
+      };
+    }
     {
       goPackagePath = "github.com/tent/http-link-go";
 
       src = fetchgit {
         url = "https://github.com/tent/http-link-go";
         rev = "ac974c61c2f990f4115b119354b5e0b47550e888";
-        sha256 = "0iwq842pvp5y77cr25yanj1cgqzmkz1aw6jzgjrrmlqqkdad5z8c";
+        sha256 = "1fph21b6vp4cm73fkkykffggi57m656x9fd1k369fr6jbvq5fffj";
       };
     }
     {
@@ -484,13 +547,22 @@ buildGoPackage rec {
         sha256 = "0njncpdbh115l5mxyks08jh91kdmy0mvbmxj9mr1psv5k97gf0pn";
       };
     }
+    {
+      goPackagePath = "github.com/xanzy/go-cloudstack";
+
+      src = fetchgit {
+        url = "https://github.com/xanzy/go-cloudstack";
+        rev = "7d6a4449b586546246087e96e5c97dbc450f4917";
+        sha256 = "18xm3d6l8qglp7m18r0pa3rfw3zjiraqvjgd893gpn5cmgnqynfl";
+      };
+    }
     {
       goPackagePath = "golang.org/x/crypto";
 
       src = fetchgit {
         url = "https://go.googlesource.com/crypto";
-        rev = "1f22c0103821b9390939b6776727195525381532";
-        sha256 = "05ahvn9g9cj7797n8ryfxv2g26v3lx1pza9d9pg97iw0rvar9i1h";
+        rev = "7682e7e3945130cf3cde089834664f68afdd1523";
+        sha256 = "1yg53yycnzn569jssij0w1jxhjs9wmscw29hasqqkvhkzdwyjzhf";
       };
     }
     {
@@ -499,7 +571,7 @@ buildGoPackage rec {
       src = fetchgit {
         url = "https://go.googlesource.com/net";
         rev = "6ccd6698c634f5d835c40c1c31848729e0cecda1";
-        sha256 = "05c7kdjkvf7hrdiv1k12nyss6s8chhakqn1adxbrrahr6rl1nhpj";
+        sha256 = "10gnjjcgzn7z9l4hyqlammilxigln4m7jriv5apcsdk81ywbjrb5";
       };
     }
     {
@@ -512,39 +584,39 @@ buildGoPackage rec {
       };
     }
     {
-      goPackagePath = "google.golang.org/api";
+      goPackagePath = "golang.org/x/sys";
 
       src = fetchgit {
-        url = "https://code.googlesource.com/google-api-go-client";
-        rev = "ddff2aff599105a55549cf173852507dfa094b7f";
-        sha256 = "03058zh0v997fxmlvd8r4m63r3z0fzg6fval6wnxw3wq22m7h3yx";
+        url = "https://go.googlesource.com/sys";
+        rev = "50c6bc5e4292a1d4e65c6e9be5f53be28bcbe28e";
+        sha256 = "0v6a1qh4znxwx5zdfsp8hwa1jrvqas9k4m6iaf734izqngyq5vmw";
       };
     }
     {
-      goPackagePath = "google.golang.org/cloud";
+      goPackagePath = "golang.org/x/text";
 
       src = fetchgit {
-        url = "https://code.googlesource.com/gocloud";
-        rev = "5a3b06f8b5da3b7c3a93da43163b872c86c509ef";
-        sha256 = "03zrw3mgh82gvfgz17k97n8hivnvvplc42c7vyr76i90n1mv29g7";
+        url = "https://go.googlesource.com/text";
+        rev = "16e1d1f27f7aba51c74c0aeb7a7ee31a75c5c63c";
+        sha256 = "1xip5sbksgf42fm0fhfkgh7cvmib8fnv5yammsdmxd9v1dgla2i1";
       };
     }
     {
-      goPackagePath = "gopkg.in/fsnotify.v1";
+      goPackagePath = "google.golang.org/appengine";
 
       src = fetchgit {
-        url = "https://gopkg.in/fsnotify.v1";
-        rev = "8611c35ab31c1c28aa903d33cf8b6e44a399b09e";
-        sha256 = "17a7z88860hhmbgmpc2si1n67s8zk3vzwv5r4wyhrsljcq0bcv9q";
+        url = "https://github.com/golang/appengine";
+        rev = "6bde959377a90acb53366051d7d587bfd7171354";
+        sha256 = "1dqi1620dj6rm9g5qshfplifxwq3dyqjvpx5n5fmkz4vazgdpz4w";
       };
     }
     {
-      goPackagePath = "gopkg.in/tomb.v1";
+      goPackagePath = "google.golang.org/cloud";
 
       src = fetchgit {
-        url = "https://gopkg.in/tomb.v1";
-        rev = "dd632973f1e7218eb1089048e0798ec9ae7dceb8";
-        sha256 = "1lqmq1ag7s4b3gc3ddvr792c5xb5k6sfn0cchr3i2s7f1c231zjv";
+        url = "https://code.googlesource.com/gocloud";
+        rev = "5a3b06f8b5da3b7c3a93da43163b872c86c509ef";
+        sha256 = "03zrw3mgh82gvfgz17k97n8hivnvvplc42c7vyr76i90n1mv29g7";
       };
     }
     {
