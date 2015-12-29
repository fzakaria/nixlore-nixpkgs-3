From: "Dan Peebles" <pumpkin@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goPackages: restructure a few more packages
Date: Tue, 29 Dec 2015 01:08:57 +0000
Message-ID: <12010.patch.8b4fc6f195b9@nixpkgs.nixlore.dev>
In-Reply-To: <12010@nixpkgs.nixlore.dev>
References: <12010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12010/commits/8b4fc6f195b9201cb57ff30a6d561ec9b32f1bcb
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 992 ++++++++++++++-------------------
 1 file changed, 416 insertions(+), 576 deletions(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 57c66de2e867..4c5bf8e49d11 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -12,7 +12,408 @@ let
     src  = fetchFromGitHub { inherit rev owner repo sha256; };
   });
 
+  gitHubPackages = specs:
+    let
+      nested =
+        stdenv.lib.mapAttrs
+          (owner: stdenv.lib.mapAttrs
+            (repo: spec: buildFromGitHub ({ inherit owner repo; } // spec))) specs;
+
+      flattened =
+        stdenv.lib.mapAttrs
+          (_: v: (stdenv.lib.head v).pkg)
+          (stdenv.lib.foldAttrsWithKey
+            (k: n: a:
+              if a == [] then
+                [n]
+              else
+                throw ''
+                  Ambiguous unqualified go package attribute requested: ${k}, provided by (at least):
+                    - ${n.owner}
+                    - ${(stdenv.lib.head a).owner}
+                  Please disambiguate by specifying a qualified ${n.owner}.${k} or similar.
+                '') []
+            (stdenv.lib.mapAttrsToList
+              (owner: stdenv.lib.mapAttrs
+                (repo: spec: { inherit owner; pkg = buildFromGitHub ({ inherit owner repo; } // spec); })) specs));
+    in flattened // nested;
+
   gitHubHierarchy = self: with self; {
+    bitly = {
+      go-hostpool = {
+        rev    = "d0e59c22a56e8dadfed24f74f452cea5a52722d2";
+        date   = "2015-03-31";
+        sha256 = "14ph12krn5zlg00vh9g6g08lkfjxnpw46nzadrfb718yl1hgyk3g";
+      };
+
+      go-simplejson = {
+        rev    = "18db6e68d8fd9cbf2e8ebe4c81a78b96fd9bf05a";
+        date   = "2015-03-31";
+        sha256 = "0lj9cxyncchlw6p35j0yym5q5waiz0giw6ri41qdwm8y3dghwwiy";
+      };
+
+      nsq = {
+        rev    = "v0.3.5";
+        sha256 = "1r7jgplzn6bgwhd4vn8045n6cmm4iqbzssbjgj7j1c28zbficy2f";
+        buildInputs = [ go-nsq go-options semver perks toml go-hostpool timer_metrics ];
+        excludedPackages = "bench";
+      };
+
+      timer_metrics = {
+        rev    = "afad1794bb13e2a094720aeb27c088aa64564895";
+        date   = "2015-02-02";
+        sha256 = "1b717vkwj63qb5kan4b92kx4rg6253l5mdb3lxpxrspy56a6rl0c";
+      };
+    };
+
+    golang = {
+      crypto = {
+        rev      = "575fdbe86e5dd89229707ebec0575ce7d088a4a6";
+        date     = "2015-08-29";
+        sha256   = "1kgv1mkw9y404pk3lcwbs0vgl133mwyp294i18jg9hp10s5d56xa";
+        goPackagePath = "golang.org/x/crypto";
+        goPackageAliases = [
+          "code.google.com/p/go.crypto"
+          "github.com/golang/crypto"
+        ];
+      };
+
+      glog = {
+        rev    = "fca8c8854093a154ff1eb580aae10276ad6b1b5f";
+        date   = "2015-07-31";
+        sha256 = "1nr2q0vas0a2f395f4shjxqpas18mjsf8yhgndsav7svngpbbpg8";
+      };
+
+      image = {
+        rev    = "8ab1ac6834edd43d91cbe24272897a87ce7e835e";
+        date   = "2015-08-23";
+        sha256 = "1ckr7yh5dx2kbvp9mis7i090ss9qcz46sazrj9f2hw4jj5g3y7dr";
+        goPackagePath = "golang.org/x/image";
+        goPackageAliases = [ "github.com/golang/image" ];
+      };
+
+      net = {
+        rev    = "62ac18b461605b4be188bbc7300e9aa2bc836cd4";
+        date   = "2015-08-29";
+        sha256 = "0lwwvbbwbf3yshxkfhn6z20gd45dkvnmw2ms36diiy34krgy402p";
+        goPackagePath = "golang.org/x/net";
+        goPackageAliases = [
+          "code.google.com/p/go.net"
+          "github.com/hashicorp/go.net"
+          "github.com/golang/net"
+        ];
+        propagatedBuildInputs = [ text crypto ];
+      };
+
+      oauth2 = {
+        rev    = "397fe7649477ff2e8ced8fc0b2696f781e53745a";
+        date   = "2015-06-23";
+        sha256 = "0fza0l7iwh6llkq2yzqn7dxi138vab0da64lnghfj1p71fprjzn8";
+        goPackagePath = "golang.org/x/oauth2";
+        goPackageAliases = [ "github.com/golang/oauth2" ];
+        propagatedBuildInputs = [ net gcloud-golang-compute-metadata ];
+      };
+
+
+      protobuf = {
+        rev    = "59b73b37c1e45995477aae817e4a653c89a858db";
+        date   = "2015-08-23";
+        sha256 = "1dx22jvhvj34ivpr7gw01fncg9yyx35mbpal4mpgnqka7ajmgjsa";
+        goPackagePath = "github.com/golang/protobuf";
+        goPackageAliases = [ "code.google.com/p/goprotobuf" ];
+      };
+
+      snappy = {
+        rev    = "723cc1e459b8eea2dea4583200fd60757d40097a";
+        date   = "2015-07-21";
+        sha256 = "0bprq0qb46f5511b5scrdqqzskqqi2z8b4yh3216rv0n1crx536h";
+        goPackageAliases = [ "code.google.com/p/snappy-go/snappy" ];
+      };
+
+      sys = {
+        rev    = "d9157a9621b69ad1d8d77a1933590c416593f24f";
+        date   = "2015-02-01";
+        sha256 = "1asdbp7rj1j1m1aar1a022wpcwbml6zih6cpbxaw7b2m8v8is931";
+        goPackagePath = "golang.org/x/sys";
+        goPackageAliases = [
+          "github.com/golang/sys"
+        ];
+      };
+
+      text = {
+        rev    = "5eb8d4684c4796dd36c74f6452f2c0fa6c79597e";
+        date   = "2015-08-27";
+        sha256 = "1cjwm2pv42dbfqc6ylr7jmma902zg4gng5aarqrbjf1k2nf2vs14";
+        goPackagePath = "golang.org/x/text";
+        goPackageAliases = [ "github.com/golang/text" ];
+      };
+
+      tools = {
+        rev    = "b48dc8da98ae78c3d11f220e7d327304c84e623a";
+        date   = "2015-08-24";
+        sha256 = "187p3jjxrw2qjnzqwwrq7f9w10zh6vcnwnfl3q7ms8rbiffpjy5c";
+        goPackagePath = "golang.org/x/tools";
+        goPackageAliases = [ "code.google.com/p/go.tools" ];
+
+        preConfigure = ''
+          # Make the builtin tools available here
+          mkdir -p $bin/bin
+          eval $(go env | grep GOTOOLDIR)
+          find $GOTOOLDIR -type f | while read x; do
+            ln -sv "$x" "$bin/bin"
+          done
+          export GOTOOLDIR=$bin/bin
+        '';
+
+        excludedPackages = "\\("
+          + stdenv.lib.concatStringsSep "\\|" ([ "testdata" ] ++ stdenv.lib.optionals (stdenv.lib.versionAtLeast go.meta.branch "1.5") [ "vet" "cover" ])
+          + "\\)";
+
+        buildInputs = [ net ];
+
+        # Do not copy this without a good reason for enabling
+        # In this case tools is heavily coupled with go itself and embeds paths.
+        allowGoReference = true;
+
+        # Set GOTOOLDIR for derivations adding this to buildInputs
+        postInstall = ''
+          mkdir -p $bin/nix-support
+          substituteAll ${../development/go-modules/tools/setup-hook.sh} $bin/nix-support/setup-hook.tmp
+          cat $bin/nix-support/setup-hook.tmp >> $bin/nix-support/setup-hook
+          rm $bin/nix-support/setup-hook.tmp
+        '';
+      };
+
+    };
+
+    google = {
+      codesearch = {
+        rev    = "a45d81b686e85d01f2838439deaf72126ccd5a96";
+        date   = "2015-06-17";
+        sha256 = "12bv3yz0l3bmsxbasfgv7scm9j719ch6pmlspv4bd4ix7wjpyhny";
+      };
+    };
+
+    hashicorp = {
+      aws-sdk-go = {
+        rev    = "e6ea0192eee4640f32ec73c0cbb71f63e4f2b65a";
+        sha256 = "1qrc2jl38marbarnl31sag7s0h18j2wx1cxkcqin5m1pqg62p4cn";
+        propagatedBuildInputs = [ go-ini ];
+        subPackages = [
+          "./aws"
+          "./gen/ec2"
+          "./gen/endpoints"
+          "./gen/iam"
+        ];
+      };
+
+      consul = {
+        rev    = "v0.5.2";
+        sha256 = "0p3lc1p346a5ipvkf15l94gn1ml3m7zz6bx0viark3hsv0a7iij7";
+        buildInputs = [
+          circbuf armon.go-metrics go-radix gomdb bolt consul-migrate go-checkpoint
+          ugorji.go go-multierror go-syslog golang-lru hcl logutils memberlist
+          net-rpc-msgpackrpc raft raft-boltdb raft-mdb scada-client serf yamux
+          muxado dns cli mapstructure columnize crypto
+        ];
+
+        # Keep consul.ui for backward compatability
+        passthru.ui = pkgs.consul-ui;
+      };
+
+      consul-migrate = {
+        rev    = "678fb10cdeae25ab309e99e655148f0bf65f9710";
+        date   = "2015-05-19";
+        sha256 = "18zqyzbc3pny700fnh4hi45i5mlsramqykikcr7lgyx7id6alf16";
+        buildInputs = [ raft raft-boltdb raft-mdb ];
+      };
+
+      consul-template = {
+        rev = "v0.9.0";
+        sha256 = "1k64rjskzn7cxn7rxab978847jq8gr4zj4cnzgznhn44nzasgymj";
+
+        # We just want the consul api not all of consul and vault
+        extraSrcs = [
+          { inherit (consul) src goPackagePath; }
+          { inherit (vault) src goPackagePath; }
+        ];
+
+        buildInputs = [ go-multierror go-syslog hcl logutils mapstructure ];
+      };
+
+      errwrap = {
+        rev    = "7554cd9344cec97297fa6649b055a8c98c2a1e55";
+        sha256 = "0kmv0p605di6jc8i1778qzass18m0mv9ks9vxxrfsiwcp4la82jf";
+      };
+
+      golang-lru = {
+        rev    = "7f9ef20a0256f494e24126014135cf893ab71e9e";
+        sha256 = "165x0p8plr3fwn4r1d11m3pxa3r8dhyk98z7x6ah35lf63jm2cwv";
+      };
+
+      go-checkpoint = {
+        rev    = "88326f6851319068e7b34981032128c0b1a6524d";
+        sha256 = "1npasn9lmvx57nw3wkswwvl5k0wmn01jpalbwv832x5wq4r0nsz4";
+      };
+
+      go-multierror = {
+        rev    = "56912fb08d85084aa318edcf2bba735b97cf35c5";
+        sha256 = "0s01cqdab2f7fxkkjjk2wqx05a1shnwlvfn45h2pi3i4gapvcn0r";
+      };
+
+      go-syslog = {
+        rev    = "42a2b573b664dbf281bd48c3cc12c086b17a39ba";
+        sha256 = "1j53m2wjyczm9m55znfycdvm4c8vfniqgk93dvzwy8vpj5gm6sb3";
+      };
+
+      hcl = {
+        rev    = "54864211433d45cb780682431585b3e573b49e4a";
+        sha256 = "07l2dydzjpdgm2d4a72hkmincn455j3nrafg6hs3c23bkvizj950";
+        buildInputs = [ go-multierror ];
+      };
+
+      logutils = {
+        rev    = "0dc08b1671f34c4250ce212759ebd880f743d883";
+        sha256 = "0rynhjwvacv9ibl2k4fwz0xy71d583ac4p33gm20k9yldqnznc7r";
+      };
+
+      mdns = {
+        rev    = "2b439d37011456df8ff83a70ffd1cd6046410113";
+        sha256 = "17zwk212zmyramnjylpvvrvbbsz0qb5crkhly6yiqkyll3qzpb96";
+        propagatedBuildInputs = [ net dns ];
+      };
+
+      memberlist = {
+        rev    = "6025015f2dc659ca2c735112d37e753bda6e329d";
+        sha256 = "01s2gwnbgvwz4wshz9d4za0p12ji4fnapnlmz3jwfcmcwjpyqfb7";
+        propagatedBuildInputs = [ ugorji.go armon.go-metrics ];
+      };
+
+      net-rpc-msgpackrpc = {
+        rev    = "d377902b7aba83dd3895837b902f6cf3f71edcb2";
+        sha256 = "05q8qlf42ygafcp8zdyx7y7kv9vpjrxnp8ak4qcszz9kgl2cg969";
+        propagatedBuildInputs = [ ugorji.go ];
+      };
+
+      raft = {
+        rev    = "a8065f298505708bf60f518c09178149f3c06f21";
+        sha256 = "122mjijphas7ybbvssxv1r36sb8i907gdr9kvplnx6yg9w52j3mn";
+        propagatedBuildInputs = [ armon.go-metrics ugorji.go ];
+      };
+
+      raft-boltdb = {
+        rev    = "d1e82c1ec3f15ee991f7cc7ffd5b67ff6f5bbaee";
+        sha256 = "0p609w6x0h6bapx4b0d91dxnp2kj7dv0534q4blyxp79shv2a8ia";
+        propagatedBuildInputs = [ bolt ugorji.go raft ];
+      };
+
+      raft-mdb = {
+        rev    = "4ec3694ffbc74d34f7532e70ef2e9c3546a0c0b0";
+        sha256 = "15l4n6zygwn3h118m2945h9jxkryaxxcgy8xij2rxjhzrzpfyj3i";
+        propagatedBuildInputs = [ gomdb ugorji.go raft ];
+      };
+
+      scada-client = {
+        rev    = "c26580cfe35393f6f4bf1b9ba55e6afe33176bae";
+        sha256 = "0s8xg49fa7d2d0vv8pi37f43rjrgkb7w6x6ydkikz1v8ccg05p3b";
+        buildInputs = [ armon.go-metrics net-rpc-msgpackrpc yamux ];
+      };
+
+      serf = {
+        rev    = "668982d8f90f5eff4a766583c1286393c1d27f68";
+        date   = "2015-05-15";
+        sha256 = "1h05h5xhaj27r1mh5zshnykax29lqjhfc0bx4v9swiwb873c24qk";
+        buildInputs = [
+          circbuf armon.go-metrics ugorji.go go-syslog logutils mdns memberlist
+          cli mapstructure columnize
+        ];
+      };
+
+      vault = {
+        rev = "v0.2.0";
+        sha256 = "133fwhzk8z3xb6mf6scmn5rbl6g4vqg4g4n6zw620fsn9wy1b9ni";
+
+        #postPatch = ''
+        #  grep -r '/gen/' | awk -F: '{print $1}' | xargs sed -i 's,/gen/,/apis/,g'
+        #'';
+
+        # We just want the consul api not all of consul
+        extraSrcs = [
+          { inherit (consul) src goPackagePath; }
+        ];
+
+        buildInputs = [
+          armon.go-metrics go-radix aws-sdk-go go-etcd structs ldap mysql gocql
+          golang-lru go-github hashicorp.aws-sdk-go errwrap go-multierror go-syslog
+          hcl logutils osext pq cli copystructure go-homedir mapstructure
+          reflectwalk columnize go-zookeeper crypto net oauth2
+        ];
+      };
+
+      yamux = {
+        rev    = "b2e55852ddaf823a85c67f798080eb7d08acd71d";
+        sha256 = "0mr87my5m8lgc0byjcddlclxg34d07cpi9p78ps3rhzq7p37g533";
+      };
+    };
+
+    michaelmacinnis ={
+      adapted = {
+        rev    = "eaea06aaff855227a71b1c58b18bc6de822e3e77";
+        date   = "2015-06-03";
+        sha256 = "0f28sn5mj48087zhjdrph2sjcznff1i1lwnwplx32bc5ax8nx5xm";
+        propagatedBuildInputs = [ sys ];
+      };
+
+      oh = {
+        rev    = "a99b5f1128247014fb2a83a775fa1813be14b67d";
+        date   = "2015-11-21";
+        sha256 = "1srl3d1flqlh2k9q9pjss72rxw82msys108x22milfylmr75v03m";
+        goPackageAliases = [ "github.com/michaelmacinnis/oh" ];
+        buildInputs = [ adapted liner ];
+        disabled = isGo14;
+      };
+    };
+
+    mitchellh = {
+      cli = {
+        rev    = "8102d0ed5ea2709ade1243798785888175f6e415";
+        sha256 = "08mj1l94pww72jy34gk9a483hpic0rrackskfw13r3ycy997w7m2";
+        propagatedBuildInputs = [ crypto ];
+      };
+
+      copystructure = {
+        rev    = "6fc66267e9da7d155a9d3bd489e00dad02666dc6";
+        sha256 = "193s5vhw68d8npjyf5yvc5j24crazvy7d5dk316hl7590qrmbxrd";
+        buildInputs = [ reflectwalk ];
+      };
+
+      gox = {
+        rev    = "e8e6fd4fe12510cc46893dff18c5188a6a6dc549";
+        sha256 = "14jb2vgfr6dv7zlw8i3ilmp125m5l28ljv41a66c9b8gijhm48k1";
+        buildInputs = [ iochan ];
+      };
+
+      go-homedir = {
+        rev    = "1f6da4a72e57d4e7edd4a7295a585e0a3999a2d4";
+        sha256 = "1l5lrsjrnwxn299mhvyxvz8hd0spkx0d31gszm4cyx21bg1xsiy9";
+      };
+
+      iochan = {
+        rev    = "b584a329b193e206025682ae6c10cdbe03b0cd77";
+        sha256 = "1fcwdhfci41ibpng2j4c1bqfng578cwzb3c00yw1lnbwwhaq9r6b";
+      };
+
+      mapstructure = {
+        rev    = "281073eb9eb092240d33ef253c404f1cca550309";
+        sha256 = "1zjx9fv29639sp1fn84rxs830z7gp7bs38yd5y1hl5adb8s5x1mh";
+      };
+
+      reflectwalk = {
+        rev    = "eecf4c70c626c7cfbb95c90195bc34d386c74ac6";
+        sha256 = "1nm2ig7gwlmf04w7dbqd8d7p64z2030fnnfbgnd56nmd7dz8gpxq";
+      };
+    };
+
     spf13 = {
       afero = {
         rev    = "90b5a9bd18a72dbf3e27160fc47acfaac6c08389";
@@ -72,207 +473,31 @@ let
         ];
       };
     };
-  };
 
-  gitHubPackages = specs:
-    let
-      nested =
-        stdenv.lib.mapAttrs
-          (owner: stdenv.lib.mapAttrs
-            (repo: spec: buildFromGitHub ({ inherit owner repo; } // spec))) specs;
+    yosssi = {
+      ace = {
+        rev    = "899eede6af0d99400b2c8886d86fd8d351074d37";
+        sha256 = "0xdzqfzaipyaa973j41yq9lbijw36kyaz523sw05kci4r5ivq4f5";
+        buildInputs = [ gohtml ];
+      };
+
+      gohtml = {
+        rev    = "ccf383eafddde21dfe37c6191343813822b30e6b";
+        sha256 = "1cghwgnx0zjdrqxzxw71riwiggd2rjs2i9p2ljhh76q3q3fd4s9f";
+        propagatedBuildInputs = [ net ];
+      };
+    };
+  };
 
-      flattened =
-        stdenv.lib.mapAttrs
-          (_: v: (stdenv.lib.head v).pkg)
-          (stdenv.lib.foldAttrsWithKey
-            (k: n: a:
-              if a == [] then
-                [n]
-              else
-                throw ''
-                  Ambiguous unqualified go package attribute requested: ${k}, provided by (at least):
-                    - ${n.owner}
-                    - ${(stdenv.lib.head a).owner}
-                  Please disambiguate by specifying a qualified ${n.owner}.${k} or similar.
-                '') []
-            (stdenv.lib.mapAttrsToList
-              (owner: stdenv.lib.mapAttrs
-                (repo: spec: { inherit owner; pkg = buildFromGitHub ({ inherit owner repo; } // spec); })) specs));
-    in flattened // nested;
 
   # These two definitions are mutually recursive
-  self = stdenv.lib.fold stdenv.lib.recursiveUpdate {} [ _self (gitHubPackages (gitHubHierarchy self)) overrides ];
+  self = stdenv.lib.fold stdenv.lib.recursiveUpdate {} [ (gitHubPackages (gitHubHierarchy self)) _self  overrides ];
   _self = with self; {
 
   inherit go buildGoPackage;
 
-  ## OFFICIAL GO PACKAGES
-
-  crypto = buildFromGitHub {
-    rev      = "575fdbe86e5dd89229707ebec0575ce7d088a4a6";
-    date     = "2015-08-29";
-    owner    = "golang";
-    repo     = "crypto";
-    sha256   = "1kgv1mkw9y404pk3lcwbs0vgl133mwyp294i18jg9hp10s5d56xa";
-    goPackagePath = "golang.org/x/crypto";
-    goPackageAliases = [
-      "code.google.com/p/go.crypto"
-      "github.com/golang/crypto"
-    ];
-  };
-
-  glog = buildFromGitHub {
-    rev    = "fca8c8854093a154ff1eb580aae10276ad6b1b5f";
-    date   = "2015-07-31";
-    owner  = "golang";
-    repo   = "glog";
-    sha256 = "1nr2q0vas0a2f395f4shjxqpas18mjsf8yhgndsav7svngpbbpg8";
-  };
-
-  codesearch = buildFromGitHub {
-    rev    = "a45d81b686e85d01f2838439deaf72126ccd5a96";
-    date   = "2015-06-17";
-    owner  = "google";
-    repo   = "codesearch";
-    sha256 = "12bv3yz0l3bmsxbasfgv7scm9j719ch6pmlspv4bd4ix7wjpyhny";
-  };
-
-  image = buildFromGitHub {
-    rev = "8ab1ac6834edd43d91cbe24272897a87ce7e835e";
-    date = "2015-08-23";
-    owner = "golang";
-    repo = "image";
-    sha256 = "1ckr7yh5dx2kbvp9mis7i090ss9qcz46sazrj9f2hw4jj5g3y7dr";
-    goPackagePath = "golang.org/x/image";
-    goPackageAliases = [ "github.com/golang/image" ];
-  };
-
-  net = buildFromGitHub {
-    rev    = "62ac18b461605b4be188bbc7300e9aa2bc836cd4";
-    date   = "2015-08-29";
-    owner  = "golang";
-    repo   = "net";
-    sha256 = "0lwwvbbwbf3yshxkfhn6z20gd45dkvnmw2ms36diiy34krgy402p";
-    goPackagePath = "golang.org/x/net";
-    goPackageAliases = [
-      "code.google.com/p/go.net"
-      "github.com/hashicorp/go.net"
-      "github.com/golang/net"
-    ];
-    propagatedBuildInputs = [ text crypto ];
-  };
-
-  oauth2 = buildFromGitHub {
-    rev = "397fe7649477ff2e8ced8fc0b2696f781e53745a";
-    date = "2015-06-23";
-    owner = "golang";
-    repo = "oauth2";
-    sha256 = "0fza0l7iwh6llkq2yzqn7dxi138vab0da64lnghfj1p71fprjzn8";
-    goPackagePath = "golang.org/x/oauth2";
-    goPackageAliases = [ "github.com/golang/oauth2" ];
-    propagatedBuildInputs = [ net gcloud-golang-compute-metadata ];
-  };
-
-
-  protobuf = buildFromGitHub {
-    rev = "59b73b37c1e45995477aae817e4a653c89a858db";
-    date = "2015-08-23";
-    owner = "golang";
-    repo = "protobuf";
-    sha256 = "1dx22jvhvj34ivpr7gw01fncg9yyx35mbpal4mpgnqka7ajmgjsa";
-    goPackagePath = "github.com/golang/protobuf";
-    goPackageAliases = [ "code.google.com/p/goprotobuf" ];
-  };
-
-  snappy = buildFromGitHub {
-    rev    = "723cc1e459b8eea2dea4583200fd60757d40097a";
-    date   = "2015-07-21";
-    owner  = "golang";
-    repo   = "snappy";
-    sha256 = "0bprq0qb46f5511b5scrdqqzskqqi2z8b4yh3216rv0n1crx536h";
-    goPackageAliases = [ "code.google.com/p/snappy-go/snappy" ];
-  };
-
-  sys = buildFromGitHub {
-    rev    = "d9157a9621b69ad1d8d77a1933590c416593f24f";
-    date   = "2015-02-01";
-    owner  = "golang";
-    repo   = "sys";
-    sha256 = "1asdbp7rj1j1m1aar1a022wpcwbml6zih6cpbxaw7b2m8v8is931";
-    goPackagePath = "golang.org/x/sys";
-    goPackageAliases = [
-      "github.com/golang/sys"
-    ];
-  };
-
-  text = buildFromGitHub {
-    rev = "5eb8d4684c4796dd36c74f6452f2c0fa6c79597e";
-    date = "2015-08-27";
-    owner = "golang";
-    repo = "text";
-    sha256 = "1cjwm2pv42dbfqc6ylr7jmma902zg4gng5aarqrbjf1k2nf2vs14";
-    goPackagePath = "golang.org/x/text";
-    goPackageAliases = [ "github.com/golang/text" ];
-  };
-
-  tools = buildFromGitHub {
-    rev = "b48dc8da98ae78c3d11f220e7d327304c84e623a";
-    date = "2015-08-24";
-    owner = "golang";
-    repo = "tools";
-    sha256 = "187p3jjxrw2qjnzqwwrq7f9w10zh6vcnwnfl3q7ms8rbiffpjy5c";
-    goPackagePath = "golang.org/x/tools";
-    goPackageAliases = [ "code.google.com/p/go.tools" ];
-
-    preConfigure = ''
-      # Make the builtin tools available here
-      mkdir -p $bin/bin
-      eval $(go env | grep GOTOOLDIR)
-      find $GOTOOLDIR -type f | while read x; do
-        ln -sv "$x" "$bin/bin"
-      done
-      export GOTOOLDIR=$bin/bin
-    '';
-
-    excludedPackages = "\\("
-      + stdenv.lib.concatStringsSep "\\|" ([ "testdata" ] ++ stdenv.lib.optionals (stdenv.lib.versionAtLeast go.meta.branch "1.5") [ "vet" "cover" ])
-      + "\\)";
-
-    buildInputs = [ net ];
-
-    # Do not copy this without a good reason for enabling
-    # In this case tools is heavily coupled with go itself and embeds paths.
-    allowGoReference = true;
-
-    # Set GOTOOLDIR for derivations adding this to buildInputs
-    postInstall = ''
-      mkdir -p $bin/nix-support
-      substituteAll ${../development/go-modules/tools/setup-hook.sh} $bin/nix-support/setup-hook.tmp
-      cat $bin/nix-support/setup-hook.tmp >> $bin/nix-support/setup-hook
-      rm $bin/nix-support/setup-hook.tmp
-    '';
-  };
-
-
   ## THIRD PARTY
 
-  ace = buildFromGitHub {
-    rev    = "899eede6af0d99400b2c8886d86fd8d351074d37";
-    owner  = "yosssi";
-    repo   = "ace";
-    sha256 = "0xdzqfzaipyaa973j41yq9lbijw36kyaz523sw05kci4r5ivq4f5";
-    buildInputs = [ gohtml ];
-  };
-
-  adapted = buildFromGitHub {
-    rev = "eaea06aaff855227a71b1c58b18bc6de822e3e77";
-    date = "2015-06-03";
-    owner = "michaelmacinnis";
-    repo = "adapted";
-    sha256 = "0f28sn5mj48087zhjdrph2sjcznff1i1lwnwplx32bc5ax8nx5xm";
-    propagatedBuildInputs = [ sys ];
-  };
-
   airbrake-go = buildFromGitHub {
     rev    = "5b5e269e1bc398d43f67e43dafff3414a59cd5a2";
     owner  = "tobi";
@@ -353,20 +578,6 @@ let
     '';
   };
 
-  hashicorp.aws-sdk-go = buildFromGitHub {
-    rev    = "e6ea0192eee4640f32ec73c0cbb71f63e4f2b65a";
-    owner  = "hashicorp";
-    repo   = "aws-sdk-go";
-    sha256 = "1qrc2jl38marbarnl31sag7s0h18j2wx1cxkcqin5m1pqg62p4cn";
-    propagatedBuildInputs = [ go-ini ];
-    subPackages = [
-      "./aws"
-      "./gen/ec2"
-      "./gen/endpoints"
-      "./gen/iam"
-    ];
-  };
-
   binarydist = buildFromGitHub {
     rev    = "9955b0ab8708602d411341e55fffd7e0700f86bd";
     owner  = "kr";
@@ -446,14 +657,6 @@ let
     sha256 = "06kwwdwa3hskdh6ws7clj1vim80dyc3ldim8k9y5qpd30x0avn5s";
   };
 
-  cli = buildFromGitHub {
-    rev = "8102d0ed5ea2709ade1243798785888175f6e415";
-    owner = "mitchellh";
-    repo = "cli";
-    sha256 = "08mj1l94pww72jy34gk9a483hpic0rrackskfw13r3ycy997w7m2";
-    propagatedBuildInputs = [ crypto ];
-  };
-
   cli-spinner = buildFromGitHub {
     rev    = "610063bb4aeef25f7645b3e6080456655ec0fb33";
     owner  = "odeke-em";
@@ -482,14 +685,6 @@ let
     sha256 = "1ghckzr8h99ckagpmb15p61xazdjmf9mjmlym634hsr9vcj84v62";
   };
 
-  copystructure = buildFromGitHub {
-    rev = "6fc66267e9da7d155a9d3bd489e00dad02666dc6";
-    owner = "mitchellh";
-    repo = "copystructure";
-    sha256 = "193s5vhw68d8npjyf5yvc5j24crazvy7d5dk316hl7590qrmbxrd";
-    buildInputs = [ reflectwalk ];
-  };
-
   confd = buildGoPackage rec {
     rev = "v0.9.0";
     name = "confd-${rev}";
@@ -511,23 +706,6 @@ let
     sha256 = "0xmxy8ay0wzd307x7xba3rmigvr6rjlpfk9fmn6ir2nc97ifv3i0";
   };
 
-  consul = buildFromGitHub {
-    rev = "v0.5.2";
-    owner = "hashicorp";
-    repo = "consul";
-    sha256 = "0p3lc1p346a5ipvkf15l94gn1ml3m7zz6bx0viark3hsv0a7iij7";
-
-    buildInputs = [
-      circbuf armon.go-metrics go-radix gomdb bolt consul-migrate go-checkpoint
-      ugorji.go go-multierror go-syslog golang-lru hcl logutils memberlist
-      net-rpc-msgpackrpc raft raft-boltdb raft-mdb scada-client serf yamux
-      muxado dns cli mapstructure columnize crypto
-    ];
-
-    # Keep consul.ui for backward compatability
-    passthru.ui = pkgs.consul-ui;
-  };
-
   consul-api = buildFromGitHub {
     inherit (consul) rev owner repo sha256;
     subPackages = [ "api" ];
@@ -554,36 +732,6 @@ let
     buildInputs = [ logrus docopt-go hipchat-go gopherduty consul-api opsgenie-go-sdk influxdb8-client ];
   };
 
-  consul-migrate = buildFromGitHub {
-    rev    = "678fb10cdeae25ab309e99e655148f0bf65f9710";
-    date   = "2015-05-19";
-    owner  = "hashicorp";
-    repo   = "consul-migrate";
-    sha256 = "18zqyzbc3pny700fnh4hi45i5mlsramqykikcr7lgyx7id6alf16";
-    buildInputs = [ raft raft-boltdb raft-mdb ];
-  };
-
-  consul-template = buildGoPackage rec {
-    rev = "v0.9.0";
-    name = "consul-template-${rev}";
-    goPackagePath = "github.com/hashicorp/consul-template";
-
-    src = fetchFromGitHub {
-      inherit rev;
-      owner = "hashicorp";
-      repo = "consul-template";
-      sha256 = "1k64rjskzn7cxn7rxab978847jq8gr4zj4cnzgznhn44nzasgymj";
-    };
-
-    # We just want the consul api not all of consul and vault
-    extraSrcs = [
-      { inherit (consul) src goPackagePath; }
-      { inherit (vault) src goPackagePath; }
-    ];
-
-    buildInputs = [ go-multierror go-syslog hcl logutils mapstructure ];
-  };
-
   context = buildGoPackage rec {
     rev = "215affda49addc4c8ef7e2534915df2c8c35c6cd";
     name = "config-${stdenv.lib.strings.substring 0 7 rev}";
@@ -757,13 +905,6 @@ let
     };
   };
 
-  errwrap = buildFromGitHub {
-    rev    = "7554cd9344cec97297fa6649b055a8c98c2a1e55";
-    owner  = "hashicorp";
-    repo   = "errwrap";
-    sha256 = "0kmv0p605di6jc8i1778qzass18m0mv9ks9vxxrfsiwcp4la82jf";
-  };
-
   etcd = buildFromGitHub {
     rev    = "v2.1.2";
     owner  = "coreos";
@@ -1027,14 +1168,6 @@ let
     doCheck = false; # please check again
   };
 
-  gohtml = buildFromGitHub {
-    rev    = "ccf383eafddde21dfe37c6191343813822b30e6b";
-    owner  = "yosssi";
-    repo   = "gohtml";
-    sha256 = "1cghwgnx0zjdrqxzxw71riwiggd2rjs2i9p2ljhh76q3q3fd4s9f";
-    propagatedBuildInputs = [ net ];
-  };
-
   gomdb = buildFromGitHub {
     rev    = "151f2e08ef45cb0e57d694b2562f351955dff572";
     owner  = "armon";
@@ -1074,13 +1207,6 @@ let
     dontRenameImports = true;
   };
 
-  golang-lru = buildFromGitHub {
-    rev    = "7f9ef20a0256f494e24126014135cf893ab71e9e";
-    owner  = "hashicorp";
-    repo   = "golang-lru";
-    sha256 = "165x0p8plr3fwn4r1d11m3pxa3r8dhyk98z7x6ah35lf63jm2cwv";
-  };
-
   golang-petname = buildFromGitHub {
     rev    = "13f8b3a4326b9a6579358543cffe82713c1d6ce4";
     owner  = "dustinkirkland";
@@ -1199,19 +1325,6 @@ let
     sha256 = "0ywa52kcii8g2a9lbqcx8ghdf6y56lqq96sl5nl9p6h74rdvmjr7";
   };
 
-  gox = buildGoPackage rec {
-    rev = "e8e6fd4fe12510cc46893dff18c5188a6a6dc549";
-    name = "gox-${stdenv.lib.strings.substring 0 7 rev}";
-    goPackagePath = "github.com/mitchellh/gox";
-    src = fetchFromGitHub {
-      inherit rev;
-      owner  = "mitchellh";
-      repo   = "gox";
-      sha256 = "14jb2vgfr6dv7zlw8i3ilmp125m5l28ljv41a66c9b8gijhm48k1";
-    };
-    buildInputs = [ iochan ];
-  };
-
   go-assert = buildGoPackage rec {
     rev = "e17e99893cb6509f428e1728281c2ad60a6b31e3";
     name = "assert-${stdenv.lib.strings.substring 0 7 rev}";
@@ -1313,13 +1426,6 @@ let
     '';
   };
 
-  go-checkpoint = buildFromGitHub {
-    rev    = "88326f6851319068e7b34981032128c0b1a6524d";
-    owner  = "hashicorp";
-    repo   = "go-checkpoint";
-    sha256 = "1npasn9lmvx57nw3wkswwvl5k0wmn01jpalbwv832x5wq4r0nsz4";
-  };
-
   go-colorable = buildFromGitHub {
     rev    = "40e4aedc8fabf8c23e040057540867186712faa5";
     owner  = "mattn";
@@ -1395,21 +1501,6 @@ let
     sha256 = "04iy8rdk19n7i18bqipknrcb8lsy1vr4d1iqyxsxq6rmb7298iwj";
   };
 
-  go-homedir = buildFromGitHub {
-    rev    = "1f6da4a72e57d4e7edd4a7295a585e0a3999a2d4";
-    owner  = "mitchellh";
-    repo   = "go-homedir";
-    sha256 = "1l5lrsjrnwxn299mhvyxvz8hd0spkx0d31gszm4cyx21bg1xsiy9";
-  };
-
-  go-hostpool = buildFromGitHub {
-    rev    = "d0e59c22a56e8dadfed24f74f452cea5a52722d2";
-    date   = "2015-03-31";
-    owner  = "bitly";
-    repo   = "go-hostpool";
-    sha256 = "14ph12krn5zlg00vh9g6g08lkfjxnpw46nzadrfb718yl1hgyk3g";
-  };
-
   go-ini = buildFromGitHub {
     rev    = "a98ad7ee00ec53921f08832bc06ecf7fd600e6a1";
     owner  = "vaughan0";
@@ -1497,13 +1588,6 @@ let
     propagatedBuildInputs = [ blackfriday ];
   };
 
-  go-multierror = buildFromGitHub {
-    rev    = "56912fb08d85084aa318edcf2bba735b97cf35c5";
-    owner  = "hashicorp";
-    repo   = "go-multierror";
-    sha256 = "0s01cqdab2f7fxkkjjk2wqx05a1shnwlvfn45h2pi3i4gapvcn0r";
-  };
-
   go-nsq = buildFromGitHub {
     rev = "v1.0.4";
     owner = "nsqio";
@@ -1582,14 +1666,6 @@ let
     sha256 = "00f2rfhsaqj2wjanh5qp73phx7x12a5pwd7lc0rjfv68l6sgpg2v";
   };
 
-  go-simplejson = buildFromGitHub {
-    rev    = "18db6e68d8fd9cbf2e8ebe4c81a78b96fd9bf05a";
-    date   = "2015-03-31";
-    owner  = "bitly";
-    repo   = "go-simplejson";
-    sha256 = "0lj9cxyncchlw6p35j0yym5q5waiz0giw6ri41qdwm8y3dghwwiy";
-  };
-
   go-snappystream = buildFromGitHub {
     rev = "028eae7ab5c4c9e2d1cb4c4ca1e53259bbe7e504";
     date = "2015-04-16";
@@ -1606,13 +1682,6 @@ let
     sha256 = "0xq2y4am8dz9w9aaq24s1npg1sn8pf2gn4nki73ylz2fpjwq9vla";
   };
 
-  go-syslog = buildFromGitHub {
-    rev    = "42a2b573b664dbf281bd48c3cc12c086b17a39ba";
-    owner  = "hashicorp";
-    repo   = "go-syslog";
-    sha256 = "1j53m2wjyczm9m55znfycdvm4c8vfniqgk93dvzwy8vpj5gm6sb3";
-  };
-
   go-systemd = buildGoPackage rec {
     rev = "2688e91251d9d8e404e86dd8f096e23b2f086958";
     name = "go-systemd-${stdenv.lib.strings.substring 0 7 rev}";
@@ -1730,14 +1799,6 @@ let
     propagatedBuildInputs = [ ansicolor ];
   };
 
-  hcl = buildFromGitHub {
-    rev  = "54864211433d45cb780682431585b3e573b49e4a";
-    owner  = "hashicorp";
-    repo   = "hcl";
-    sha256 = "07l2dydzjpdgm2d4a72hkmincn455j3nrafg6hs3c23bkvizj950";
-    buildInputs = [ go-multierror ];
-  };
-
   hipchat-go = buildGoPackage rec {
     rev = "1dd13e154219c15e2611fe46adbb6bf65db419b7";
     name = "hipchat-go-${stdenv.lib.strings.substring 0 7 rev}";
@@ -1827,13 +1888,6 @@ let
     sha256 = "1y6wf1s51c90qc1aki8qikkw1wqapzjzr690xrmnrngsfpdyvkrc";
   };
 
-  iochan = buildFromGitHub {
-    rev    = "b584a329b193e206025682ae6c10cdbe03b0cd77";
-    owner  = "mitchellh";
-    repo   = "iochan";
-    sha256 = "1fcwdhfci41ibpng2j4c1bqfng578cwzb3c00yw1lnbwwhaq9r6b";
-  };
-
   ipfs = buildFromGitHub{
     rev = "43622bd5eed1f62d53d364dc771bbb500939d9e6";
     date   = "2015-10-30";
@@ -1942,13 +1996,6 @@ let
     propagatedBuildInputs = [ airbrake-go bugsnag-go raven-go ];
   };
 
-  logutils = buildFromGitHub {
-    rev    = "0dc08b1671f34c4250ce212759ebd880f743d883";
-    owner  = "hashicorp";
-    repo   = "logutils";
-    sha256 = "0rynhjwvacv9ibl2k4fwz0xy71d583ac4p33gm20k9yldqnznc7r";
-  };
-
   luhn = buildFromGitHub {
     rev    = "0c8388ff95fa92d4094011e5a04fc99dea3d1632";
     date   = "2015-01-13";
@@ -1987,58 +2034,6 @@ let
     };
   };
 
-  mapstructure = buildFromGitHub {
-    rev    = "281073eb9eb092240d33ef253c404f1cca550309";
-    owner  = "mitchellh";
-    repo   = "mapstructure";
-    sha256 = "1zjx9fv29639sp1fn84rxs830z7gp7bs38yd5y1hl5adb8s5x1mh";
-  };
-
-  mdns = buildGoPackage rec {
-    rev = "2b439d37011456df8ff83a70ffd1cd6046410113";
-    name = "mdns-${stdenv.lib.strings.substring 0 7 rev}";
-    goPackagePath = "github.com/hashicorp/mdns";
-
-    src = fetchFromGitHub {
-      inherit rev;
-      owner = "hashicorp";
-      repo = "mdns";
-      sha256 = "17zwk212zmyramnjylpvvrvbbsz0qb5crkhly6yiqkyll3qzpb96";
-    };
-
-    propagatedBuildInputs = [ net dns ];
-  };
-
-  memberlist = buildGoPackage rec {
-    rev = "6025015f2dc659ca2c735112d37e753bda6e329d";
-    name = "memberlist-${stdenv.lib.strings.substring 0 7 rev}";
-    goPackagePath = "github.com/hashicorp/memberlist";
-
-    src = fetchFromGitHub {
-      inherit rev;
-      owner = "hashicorp";
-      repo = "memberlist";
-      sha256 = "01s2gwnbgvwz4wshz9d4za0p12ji4fnapnlmz3jwfcmcwjpyqfb7";
-    };
-
-    propagatedBuildInputs = [ ugorji.go armon.go-metrics ];
-  };
-
-  memberlist_v2 = buildGoPackage rec {
-    rev = "165267096ca647f00cc0b59a8f1ede9a96cbfbb1";
-    name = "memberlist-${stdenv.lib.strings.substring 0 7 rev}";
-    goPackagePath = "github.com/hashicorp/memberlist";
-
-    src = fetchFromGitHub {
-      inherit rev;
-      owner = "hashicorp";
-      repo = "memberlist";
-      sha256 = "09lh79xqy7q0gy23x22lpfwihb5acr750vxl2fx0i4b88kq1vrzh";
-    };
-
-    propagatedBuildInputs = [ ugorji.go armon.go-metrics ];
-  };
-
   mesos-dns = buildFromGitHub {
     rev = "v0.1.2";
     owner = "mesosphere";
@@ -2164,21 +2159,6 @@ let
     sha256 = "185af0x475hq2wmm2zdvxjyslkplf8zzqijdxa937zqxq63qiw4w";
   };
 
-  net-rpc-msgpackrpc = buildGoPackage rec {
-    rev = "d377902b7aba83dd3895837b902f6cf3f71edcb2";
-    name = "net-rpc-msgpackrpc-${stdenv.lib.strings.substring 0 7 rev}";
-    goPackagePath = "github.com/hashicorp/net-rpc-msgpackrpc";
-
-    src = fetchFromGitHub {
-      inherit rev;
-      owner = "hashicorp";
-      repo = "net-rpc-msgpackrpc";
-      sha256 = "05q8qlf42ygafcp8zdyx7y7kv9vpjrxnp8ak4qcszz9kgl2cg969";
-    };
-
-    propagatedBuildInputs = [ ugorji.go ];
-  };
-
   ngrok = buildFromGitHub {
     rev = "1.7.1";
     owner = "inconshreveable";
@@ -2203,17 +2183,6 @@ let
     buildFlags = [ "-tags release" ];
   };
 
-  nsq = buildFromGitHub {
-    rev = "v0.3.5";
-    owner = "bitly";
-    repo = "nsq";
-    sha256 = "1r7jgplzn6bgwhd4vn8045n6cmm4iqbzssbjgj7j1c28zbficy2f";
-
-    excludedPackages = "bench";
-
-    buildInputs = [ go-nsq go-options semver perks toml go-hostpool timer_metrics ];
-  };
-
   ntp = buildFromGitHub {
     rev    = "0a5264e2563429030eb922f258229ae3fee5b5dc";
     owner  = "beevik";
@@ -2268,17 +2237,6 @@ let
     doCheck = false; # check this again
   };
 
-  oh = buildFromGitHub {
-    rev = "a99b5f1128247014fb2a83a775fa1813be14b67d";
-    date = "2015-11-21";
-    owner = "michaelmacinnis";
-    repo = "oh";
-    sha256 = "1srl3d1flqlh2k9q9pjss72rxw82msys108x22milfylmr75v03m";
-    goPackageAliases = [ "github.com/michaelmacinnis/oh" ];
-    buildInputs = [ adapted liner ];
-    disabled = isGo14;
-  };
-
   openssl = buildFromGitHub {
     rev = "4c6dbafa5ec35b3ffc6a1b1e1fe29c3eba2053ec";
     owner = "10gen";
@@ -2818,51 +2776,6 @@ let
     sha256 = "0bhp768b8ha6f25dmhwn9q8m2lkbn4qnjf8n7pizk25jn5zjdvc8";
   };
 
-  raft = buildGoPackage rec {
-    rev = "a8065f298505708bf60f518c09178149f3c06f21";
-    name = "raft-${stdenv.lib.strings.substring 0 7 rev}";
-    goPackagePath = "github.com/hashicorp/raft";
-
-    src = fetchFromGitHub {
-      inherit rev;
-      owner  = "hashicorp";
-      repo   = "raft";
-      sha256 = "122mjijphas7ybbvssxv1r36sb8i907gdr9kvplnx6yg9w52j3mn";
-    };
-
-    propagatedBuildInputs = [ armon.go-metrics ugorji.go ];
-  };
-
-  raft-boltdb = buildGoPackage rec {
-    rev = "d1e82c1ec3f15ee991f7cc7ffd5b67ff6f5bbaee";
-    name = "raft-boltdb-${stdenv.lib.strings.substring 0 7 rev}";
-    goPackagePath = "github.com/hashicorp/raft-boltdb";
-
-    src = fetchFromGitHub {
-      inherit rev;
-      owner  = "hashicorp";
-      repo   = "raft-boltdb";
-      sha256 = "0p609w6x0h6bapx4b0d91dxnp2kj7dv0534q4blyxp79shv2a8ia";
-    };
-
-    propagatedBuildInputs = [ bolt ugorji.go raft ];
-  };
-
-  raft-mdb = buildGoPackage rec {
-    rev = "4ec3694ffbc74d34f7532e70ef2e9c3546a0c0b0";
-    name = "raft-mdb-${stdenv.lib.strings.substring 0 7 rev}";
-    goPackagePath = "github.com/hashicorp/raft-mdb";
-
-    src = fetchFromGitHub {
-      inherit rev;
-      owner  = "hashicorp";
-      repo   = "raft-mdb";
-      sha256 = "15l4n6zygwn3h118m2945h9jxkryaxxcgy8xij2rxjhzrzpfyj3i";
-    };
-
-    propagatedBuildInputs = [ gomdb ugorji.go raft ];
-  };
-
   ratelimit = buildFromGitHub {
     rev    = "772f5c38e468398c4511514f4f6aa9a4185bc0a0";
     date   = "2015-06-19";
@@ -2901,13 +2814,6 @@ let
     buildInputs = [ xdr syncthing-protocol011 ratelimit syncthing-lib ];
   };
 
-  reflectwalk = buildFromGitHub {
-    rev    = "eecf4c70c626c7cfbb95c90195bc34d386c74ac6";
-    owner  = "mitchellh";
-    repo   = "reflectwalk";
-    sha256 = "1nm2ig7gwlmf04w7dbqd8d7p64z2030fnnfbgnd56nmd7dz8gpxq";
-  };
-
   revel = buildGoPackage rec {
     rev = "v0.12.0";
     name = "revel-${rev}";
@@ -2965,21 +2871,6 @@ let
     sha256 = "1cnbzcf47cn796rcjpph1s64qrabhkv5dn9sbynsy7m9zdwr5f01";
   };
 
-  scada-client = buildGoPackage rec {
-    rev = "c26580cfe35393f6f4bf1b9ba55e6afe33176bae";
-    name = "scada-client-${stdenv.lib.strings.substring 0 7 rev}";
-    goPackagePath = "github.com/hashicorp/scada-client";
-
-    src = fetchFromGitHub {
-      inherit rev;
-      owner  = "hashicorp";
-      repo   = "scada-client";
-      sha256 = "0s8xg49fa7d2d0vv8pi37f43rjrgkb7w6x6ydkikz1v8ccg05p3b";
-    };
-
-    buildInputs = [ armon.go-metrics net-rpc-msgpackrpc yamux ];
-  };
-
   seelog = buildFromGitHub {
     rev = "c510775bb50d98213cfafca75a4bc5e3fddc8d8f";
     date = "2015-05-26";
@@ -2996,19 +2887,6 @@ let
     sha256 = "19ifi0na4cj23q3h8xv89mx7p48y0ciymhmlrq9milm0xz80wk10";
   };
 
-  serf = buildFromGitHub {
-    rev = "668982d8f90f5eff4a766583c1286393c1d27f68";
-    date = "2015-05-15";
-    owner  = "hashicorp";
-    repo   = "serf";
-    sha256 = "1h05h5xhaj27r1mh5zshnykax29lqjhfc0bx4v9swiwb873c24qk";
-
-    buildInputs = [
-      circbuf armon.go-metrics ugorji.go go-syslog logutils mdns memberlist
-      cli mapstructure columnize
-    ];
-  };
-
   sets = buildGoPackage rec {
     rev = "6c54cb57ea406ff6354256a4847e37298194478f";
     name = "sets-${stdenv.lib.strings.substring 0 7 rev}";
@@ -3213,14 +3091,6 @@ let
     propagatedBuildInputs = [ pty ];
   };
 
-  timer_metrics = buildFromGitHub {
-    rev = "afad1794bb13e2a094720aeb27c088aa64564895";
-    date = "2015-02-02";
-    owner = "bitly";
-    repo = "timer_metrics";
-    sha256 = "1b717vkwj63qb5kan4b92kx4rg6253l5mdb3lxpxrspy56a6rl0c";
-  };
-
   tomb = buildFromGitHub {
     rev = "14b3d72120e8d10ea6e6b7f87f7175734b1faab8";
     owner = "go-tomb";
@@ -3264,29 +3134,6 @@ let
     sha256 = "0hswk9ihv3js5blp9pk2bpig64zkmyp5p1zhmgydfhb0dr2w8iad";
   };
 
-  vault = buildFromGitHub {
-    rev = "v0.2.0";
-    owner = "hashicorp";
-    repo = "vault";
-    sha256 = "133fwhzk8z3xb6mf6scmn5rbl6g4vqg4g4n6zw620fsn9wy1b9ni";
-
-    #postPatch = ''
-    #  grep -r '/gen/' | awk -F: '{print $1}' | xargs sed -i 's,/gen/,/apis/,g'
-    #'';
-
-    # We just want the consul api not all of consul
-    extraSrcs = [
-      { inherit (consul) src goPackagePath; }
-    ];
-
-    buildInputs = [
-      armon.go-metrics go-radix aws-sdk-go go-etcd structs ldap mysql gocql
-      golang-lru go-github hashicorp.aws-sdk-go errwrap go-multierror go-syslog
-      hcl logutils osext pq cli copystructure go-homedir mapstructure
-      reflectwalk columnize go-zookeeper crypto net oauth2
-    ];
-  };
-
   vcs = buildFromGitHub {
     rev    = "1.0.0";
     owner  = "Masterminds";
@@ -3336,13 +3183,6 @@ let
     goPackagePath = "gopkg.in/yaml.v2";
   };
 
-  yamux = buildFromGitHub {
-    rev    = "b2e55852ddaf823a85c67f798080eb7d08acd71d";
-    owner  = "hashicorp";
-    repo   = "yamux";
-    sha256 = "0mr87my5m8lgc0byjcddlclxg34d07cpi9p78ps3rhzq7p37g533";
-  };
-
   xdr = buildFromGitHub {
     rev    = "e467b5aeb65ca8516fb3925c84991bf1d7cc935e";
     date   = "2015-04-08";
