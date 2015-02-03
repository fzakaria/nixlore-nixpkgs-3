From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] Port nsq to buildGoPackage
Date: Tue, 03 Feb 2015 17:17:07 +0000
Message-ID: <6119.patch.7cd816e8da6f@nixpkgs.nixlore.dev>
In-Reply-To: <6119@nixpkgs.nixlore.dev>
References: <6119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6119/commits/7cd816e8da6fdf27308f240fd7bea313d2d04bfc
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nsq/default.nix   |  39 ++++-----
 pkgs/servers/nsq/deps.nix      | 134 -----------------------------
 pkgs/top-level/go-packages.nix | 148 ++++++++++++++++++++++++++++++++-
 3 files changed, 163 insertions(+), 158 deletions(-)
 delete mode 100644 pkgs/servers/nsq/deps.nix

diff --git a/pkgs/servers/nsq/default.nix b/pkgs/servers/nsq/default.nix
index 4d32c3203c7d..9810250943c4 100644
--- a/pkgs/servers/nsq/default.nix
+++ b/pkgs/servers/nsq/default.nix
@@ -1,33 +1,26 @@
-{ stdenv, lib, go, fetchurl, fetchgit, fetchhg, fetchbzr, fetchFromGitHub }:
+{ lib, goPackages, fetchurl, fetchgit, fetchhg, fetchbzr, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
+with goPackages;
+
+buildGoPackage rec {
   version = "0.2.28";
   name = "nsq-${version}";
-
-  src = import ./deps.nix {
-    inherit stdenv lib fetchgit fetchhg fetchbzr fetchFromGitHub;
+  goPackagePath = "github.com/bitly/nsq";
+  src = fetchFromGitHub {
+    owner = "bitly";
+    repo = "nsq";
+    rev = "v${version}";
+    sha256 = "0drmf1j5w3q4l6f7xjy3y7d7cl50gcx0qwci6mahxsyaaclx60yx";
   };
 
-  buildInputs = [ go ];
-
-  buildPhase = ''
-    export GOPATH=$src
-    apps=(nsq_pubsub nsq_stat nsq_tail nsq_to_file nsq_to_http nsq_to_nsq nsqd nsqlookupd)
-
-    mkdir build
-
-    go build -v -o build/nsqadmin github.com/bitly/nsq/nsqadmin
-    for app in "''${apps[@]}"; do
-      go build -v -o build/$app github.com/bitly/nsq/apps/$app
-    done
-  '';
+  subPackages = [ "nsqadmin" ] ++
+                map (x: "apps/"+x) [ "nsq_pubsub" "nsq_stat" "nsq_tail"
+                                     "nsq_to_file" "nsq_to_http" "nsq_to_nsq"
+                                     "nsqd" "nsqlookupd" ];
 
-  installPhase = ''
-    mkdir -p $out/bin
-    mv build/* $out/bin
-  '';
+  buildInputs = [ go-nsq go-options toml perks go-hostpool ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "A realtime distributed messaging platform";
     homepage = http://nsq.io/;
     license = licenses.mit;
diff --git a/pkgs/servers/nsq/deps.nix b/pkgs/servers/nsq/deps.nix
deleted file mode 100644
index bd98357ece62..000000000000
--- a/pkgs/servers/nsq/deps.nix
+++ /dev/null
@@ -1,134 +0,0 @@
-{ stdenv, lib, fetchgit, fetchhg, fetchbzr, fetchFromGitHub }:
-
-let
-  goDeps = [
-    {
-      root = "code.google.com/p/snappy-go";
-      src = fetchhg {
-        url = "http://code.google.com/p/snappy-go";
-        rev = "14";
-        sha256 = "0ywa52kcii8g2a9lbqcx8ghdf6y56lqq96sl5nl9p6h74rdvmjr7";
-      };
-    }
-    {
-      root = "github.com/BurntSushi/toml";
-      src = fetchFromGitHub {
-        owner = "BurntSushi";
-        repo = "toml";
-        rev = "f87ce853111478914f0bcffa34d43a93643e6eda";
-        sha256 = "0g8203y9ycf34j2q3ymxb8nh4habgwdrjn9vdgrginllx73yq565";
-      };
-    }
-    {
-      root = "github.com/bitly/go-hostpool";
-      src = fetchFromGitHub {
-        owner = "bitly";
-        repo = "go-hostpool";
-        rev = "fed86fae5cacdc77e7399937e2f8836563620a2e";
-        sha256 = "0nbssfp5ksj4hhc0d8lfq54afd9nqv6qzk3vi6rinxr3fgplrj44";
-      };
-    }
-    {
-      root = "github.com/bitly/go-nsq";
-      src = fetchFromGitHub {
-        owner = "bitly";
-        repo = "go-nsq";
-        rev = "c79a282f05364e340eadc2ce2f862a3d44eea9c0";
-        sha256 = "19jlwj5419p5xwjzfnzlddjnbh5g7ifnqhd00i5p0b6ww1gk011p";
-      };
-    }
-    {
-      root = "github.com/bitly/go-simplejson";
-      src = fetchFromGitHub {
-        owner = "bitly";
-        repo = "go-simplejson";
-        rev = "1cfceb0e12f47ec02665ef480212d7b531d6f4c5";
-        sha256 = "1d8x0himl58qn87lv418djy6mbs66p9ai3zpqq13nhkfl67fj3bi";
-      };
-    }
-    {
-      root = "github.com/bitly/nsq";
-      src = fetchFromGitHub {
-        owner = "bitly";
-        repo = "nsq";
-        rev = "048691a8242c9ec224fc46bf7d05f321026b69f8";
-        sha256 = "0drmf1j5w3q4l6f7xjy3y7d7cl50gcx0qwci6mahxsyaaclx60yx";
-      };
-    }
-    {
-      root = "github.com/bmizerany/assert";
-      src = fetchFromGitHub {
-        owner = "bmizerany";
-        repo = "assert";
-        rev = "e17e99893cb6509f428e1728281c2ad60a6b31e3";
-        sha256 = "1lfrvqqmb09y6pcr76yjv4r84cshkd4s7fpmiy7268kfi2cvqnpc";
-      };
-    }
-    {
-      root = "github.com/bmizerany/perks";
-      src = fetchFromGitHub {
-        owner = "bmizerany";
-        repo = "perks";
-        rev = "aac9e2eab5a334037057336897fd10b0289a5ae8";
-        sha256 = "1d027jgc327qz5xmal0hrpqvsj45i9yqmm9pxk3xp3hancvz3l3k";
-      };
-    }
-    {
-      root = "github.com/kr/pretty";
-      src = fetchFromGitHub {
-        owner = "kr";
-        repo = "pretty";
-        rev = "bc9499caa0f45ee5edb2f0209fbd61fbf3d9018f";
-        sha256 = "1m61y592qsnwsqn76v54mm6h2pcvh4wlzbzscc1ag645x0j33vvl";
-      };
-    }
-    {
-      root = "github.com/kr/pty";
-      src = fetchFromGitHub {
-        owner = "kr";
-        repo = "pty";
-        rev = "67e2db24c831afa6c64fc17b4a143390674365ef";
-        sha256 = "1l3z3wbb112ar9br44m8g838z0pq2gfxcp5s3ka0xvm1hjvanw2d";
-      };
-    }
-    {
-      root = "github.com/kr/text";
-      src = fetchFromGitHub {
-        owner = "kr";
-        repo = "text";
-        rev = "6807e777504f54ad073ecef66747de158294b639";
-        sha256 = "1wkszsg08zar3wgspl9sc8bdsngiwdqmg3ws4y0bh02sjx5a4698";
-      };
-    }
-    {
-      root = "github.com/mreiferson/go-options";
-      src = fetchFromGitHub {
-        owner = "mreiferson";
-        repo = "go-options";
-        rev = "896a539cd709f4f39d787562d1583c016ce7517e";
-        sha256 = "0hg0n5grcjcj5719rqchz0plp39wfk3znqxw8y354k4jwsqwmn17";
-      };
-    }
-    {
-      root = "github.com/mreiferson/go-snappystream";
-      src = fetchFromGitHub {
-        owner = "mreiferson";
-        repo = "go-snappystream";
-        rev = "97c96e6648e99c2ce4fe7d169aa3f7368204e04d";
-        sha256 = "08ylvx9r6b1fi76v6cqjvny4yqsvcqjfsg93jdrgs7hi4mxvxynn";
-      };
-    }
-  ];
-
-in
-
-stdenv.mkDerivation rec {
-  name = "go-deps";
-
-  buildCommand =
-    lib.concatStrings
-      (map (dep: ''
-              mkdir -p $out/src/`dirname ${dep.root}`
-              ln -s ${dep.src} $out/src/${dep.root}
-            '') goDeps);
-}
diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 1060a78ce601..570388f0df30 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -1,7 +1,7 @@
 /* This file defines the composition for Go packages. */
 
 { overrides, stdenv, go, buildGoPackage, git, pkgconfig, libusb
-, fetchgit, fetchhg, fetchurl, fetchFromGitHub }:
+, fetchgit, fetchhg, fetchurl, fetchFromGitHub, fetchbzr }:
 
 let self = _self // overrides; _self = with self; {
 
@@ -213,6 +213,18 @@ let self = _self // overrides; _self = with self; {
     doCheck = false; # please check again
   };
 
+  go-assert = buildGoPackage rec {
+    rev = "e17e99893cb6509f428e1728281c2ad60a6b31e3";
+    name = "assert-${stdenv.lib.strings.substring 0 7 rev}";
+    goPackagePath = "github.com/bmizerany/assert";
+    src = fetchFromGitHub {
+      inherit rev;
+      owner = "bmizerany";
+      repo = "assert";
+      sha256 = "1lfrvqqmb09y6pcr76yjv4r84cshkd4s7fpmiy7268kfi2cvqnpc";
+    };
+  };
+
   go-bencode = buildGoPackage rec {
     version = "1.1.1";
     name = "go-bencode-${version}";
@@ -271,6 +283,18 @@ let self = _self // overrides; _self = with self; {
     subPackages = [ "fuse" "fuse/nodefs" "fuse/pathfs" ];
   };
 
+  go-hostpool = buildGoPackage rec {
+    rev = "fed86fae5cacdc77e7399937e2f8836563620a2e";
+    name = "go-hostpool-${stdenv.lib.strings.substring 0 7 rev}";
+    goPackagePath = "github.com/bitly/go-hostpool";
+    src = fetchFromGitHub {
+      inherit rev;
+      owner = "bitly";
+      repo = "go-hostpool";
+      sha256 = "0nbssfp5ksj4hhc0d8lfq54afd9nqv6qzk3vi6rinxr3fgplrj44";
+    };
+  };
+
   rcrowley.go-metrics = buildGoPackage rec {
     rev = "f770e6f5e91a8770cecee02d5d3f7c00b023b4df";
     name = "rcrowley.go-metrics-${stdenv.lib.strings.substring 0 7 rev}";
@@ -309,6 +333,56 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  go-nsq = buildGoPackage rec {
+    rev = "c79a282f05364e340eadc2ce2f862a3d44eea9c0";
+    name = "go-nsq-${stdenv.lib.strings.substring 0 7 rev}";
+    goPackagePath = "github.com/bitly/go-nsq";
+    src = fetchFromGitHub {
+      inherit rev;
+      owner = "bitly";
+      repo = "go-nsq";
+      sha256 = "19jlwj5419p5xwjzfnzlddjnbh5g7ifnqhd00i5p0b6ww1gk011p";
+    };
+    propagatedBuildInputs = [ go-simplejson go-snappystream ];
+  };
+
+  go-options = buildGoPackage rec {
+    rev = "896a539cd709f4f39d787562d1583c016ce7517e";
+    name = "go-options-${stdenv.lib.strings.substring 0 7 rev}";
+    goPackagePath = "github.com/mreiferson/go-options";
+    src = fetchFromGitHub {
+      inherit rev;
+      owner = "mreiferson";
+      repo = "go-options";
+      sha256 = "0hg0n5grcjcj5719rqchz0plp39wfk3znqxw8y354k4jwsqwmn17";
+    };
+  };
+
+  go-simplejson = buildGoPackage rec {
+    rev = "1cfceb0e12f47ec02665ef480212d7b531d6f4c5";
+    name = "go-simplejson-${stdenv.lib.strings.substring 0 7 rev}";
+    goPackagePath = "github.com/bitly/go-simplejson";
+    src = fetchFromGitHub {
+      inherit rev;
+      owner = "bitly";
+      repo = "go-simplejson";
+      sha256 = "1d8x0himl58qn87lv418djy6mbs66p9ai3zpqq13nhkfl67fj3bi";
+    };
+  };
+
+  go-snappystream = buildGoPackage rec {
+    rev = "97c96e6648e99c2ce4fe7d169aa3f7368204e04d";
+    name = "go-snappystream-${stdenv.lib.strings.substring 0 7 rev}";
+    goPackagePath = "github.com/mreiferson/go-snappystream";
+    src = fetchFromGitHub {
+      inherit rev;
+      owner = "mreiferson";
+      repo = "go-snappystream";
+      sha256 = "08ylvx9r6b1fi76v6cqjvny4yqsvcqjfsg93jdrgs7hi4mxvxynn";
+    };
+    propagatedBuildInputs = [ snappy-go ];
+  };
+
   go-syslog = buildGoPackage rec {
     rev = "ac3963b72ac367e48b1e68a831e62b93fb69091c";
     name = "go-syslog-${stdenv.lib.strings.substring 0 7 rev}";
@@ -524,6 +598,18 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  perks = buildGoPackage rec {
+    rev = "aac9e2eab5a334037057336897fd10b0289a5ae8";
+    name = "perks-${stdenv.lib.strings.substring 0 7 rev}";
+    goPackagePath = "github.com/bmizerany/perks";
+    src = fetchFromGitHub {
+      inherit rev;
+      owner = "bmizerany";
+      repo = "perks";
+      sha256 = "1d027jgc327qz5xmal0hrpqvsj45i9yqmm9pxk3xp3hancvz3l3k";
+    };
+  };
+
   pflag = buildGoPackage rec {
     date = "20131112";
     rev = "94e98a55fb412fcbcfc302555cb990f5e1590627";
@@ -537,6 +623,41 @@ let self = _self // overrides; _self = with self; {
     doCheck = false; # bad import path in tests
   };
 
+  pretty = buildGoPackage rec {
+    rev = "bc9499caa0f45ee5edb2f0209fbd61fbf3d9018f";
+    name = "pretty-${stdenv.lib.strings.substring 0 7 rev}";
+    goPackagePath = "github.com/kr/pretty";
+    src = fetchFromGitHub {
+      inherit rev;
+      owner = "kr";
+      repo = "pretty";
+      sha256 = "1m61y592qsnwsqn76v54mm6h2pcvh4wlzbzscc1ag645x0j33vvl";
+    };
+  };
+
+  pty = buildGoPackage rec {
+    rev = "67e2db24c831afa6c64fc17b4a143390674365ef";
+    name = "pty-${stdenv.lib.strings.substring 0 7 rev}";
+    goPackagePath = "github.com/kr/pty";
+    src = fetchFromGitHub {
+      inherit rev;
+      owner = "kr";
+      repo = "pty";
+      sha256 = "1l3z3wbb112ar9br44m8g838z0pq2gfxcp5s3ka0xvm1hjvanw2d";
+    };
+  };
+
+  snappy-go = buildGoPackage rec {
+    rev = "14";
+    name = "snappy-go-${rev}";
+    goPackagePath = "code.google.com/p/snappy-go";
+    src = fetchhg {
+      inherit rev;
+      url = "http://code.google.com/p/snappy-go";
+      sha256 = "0ywa52kcii8g2a9lbqcx8ghdf6y56lqq96sl5nl9p6h74rdvmjr7";
+    };
+  };
+
   stathat = buildGoPackage rec {
     rev = "01d012b9ee2ecc107cb28b6dd32d9019ed5c1d77";
     name = "stathat-${stdenv.lib.strings.substring 0 7 rev}";
@@ -563,6 +684,31 @@ let self = _self // overrides; _self = with self; {
     subPackages = [ "./" ]; # prevent building _demos
   };
 
+  kr.text = buildGoPackage rec {
+    rev = "6807e777504f54ad073ecef66747de158294b639";
+    name = "kr.text-${stdenv.lib.strings.substring 0 7 rev}";
+    goPackagePath = "github.com/kr/text";
+    src = fetchFromGitHub {
+      inherit rev;
+      owner = "kr";
+      repo = "text";
+      sha256 = "1wkszsg08zar3wgspl9sc8bdsngiwdqmg3ws4y0bh02sjx5a4698";
+    };
+    propagatedBuildInputs = [ pty ];
+  };
+
+  toml = buildGoPackage rec {
+    rev = "f87ce853111478914f0bcffa34d43a93643e6eda";
+    name = "toml-${stdenv.lib.strings.substring 0 7 rev}";
+    goPackagePath = "github.com/BurntSushi/toml";
+    src = fetchFromGitHub {
+      inherit rev;
+      owner = "BurntSushi";
+      repo = "toml";
+      sha256 = "0g8203y9ycf34j2q3ymxb8nh4habgwdrjn9vdgrginllx73yq565";
+    };
+  };
+
   usb = buildGoPackage rec {
     rev = "69aee4530ac705cec7c5344418d982aaf15cf0b1";
     name = "usb-${stdenv.lib.strings.substring 0 7 rev}";
