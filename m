From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lbrynet: init at 0.9.1
Date: Mon, 20 Mar 2017 07:24:38 +0000
Message-ID: <24110.patch.56bff818f684@nixpkgs.nixlore.dev>
In-Reply-To: <24110@nixpkgs.nixlore.dev>
References: <24110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24110/commits/56bff818f684886ec987f2d7f31cf63d1d207f0d
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    |   2 +
 pkgs/top-level/python-packages.nix | 123 +++++++++++++++++++++++++++++
 2 files changed, 125 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 63821dedc2b1..f8172ce8b0da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2525,6 +2525,8 @@ with pkgs;
 
   lesspipe = callPackage ../tools/misc/lesspipe { };
 
+  lbrynet = pythonPackages.lbrynet;
+
   liquidsoap = callPackage ../tools/audio/liquidsoap/full.nix {
     ffmpeg = ffmpeg_2;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf06f64421e1..ba3edec75b09 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -173,6 +173,15 @@ in {
     };
   };
 
+  base58 = buildPythonPackage rec {
+    name = "base58-0.2.4";
+
+    srcs = pkgs.fetchurl {
+      url = "mirror://pypi/b/base58/${name}.tar.gz";
+      sha256 = "130mh7sqdlfawi0vyrva88rqdi5nc9aks0s15y0gn6m8qz5lvjwp";
+    };
+  };
+
   # packages defined elsewhere
 
   blivet = callPackage ../development/python-modules/blivet { };
@@ -230,6 +239,16 @@ in {
     };
   };
 
+  envparse = buildPythonPackage rec {
+    name = "envparse-0.2.0";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/e/envparse/${name}.tar.gz";
+      sha256 = "1dvf0m2jc49s3150b6hwi644apn0zq3g1bdl9q97zljmpckrlfsg";
+    };
+
+    doCheck = false;
+  };
+
   dbus-python = callPackage ../development/python-modules/dbus {
     dbus = pkgs.dbus;
   };
@@ -5749,6 +5768,53 @@ in {
     };
   };
 
+  lbrynet = buildPythonPackage rec {
+    name = "lbrynet-${version}";
+    version = "0.9.1";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "lbryio";
+      repo = "lbry";
+      rev = "v${version}";
+      sha256 = "0na65jsawzw07nkx19q3n9gc8q0zhrk3pc93rwq4hsqg4wnpd1vy";
+    };
+
+    propagatedBuildInputs = with self; [
+      base58
+      envparse
+      jsonrpc
+      jsonschema
+      lbryum
+      miniupnpc
+      pyyaml
+      seccure
+      twisted
+      txJSON-RPC
+    ];
+  };
+
+  lbryum = buildPythonPackage rec {
+    name = "lbryum-${version}";
+    version = "2.7.13";
+
+    propagatedBuildInputs = with self; [
+      protobuf3_0 slowaes pbkdf2 ecdsa appdirs jsonrpclib dns requests qrcode
+      requests-futures
+    ];
+
+    preBuild = ''
+      sed -i 's/protobuf==3.0.0/protobuf>=3.0.0/' setup.py
+    '';
+
+    src = pkgs.fetchFromGitHub rec {
+      owner = "lbryio";
+      repo = "lbryum";
+      rev = "v${version}";
+      sha256 = "0zb2k3p2ihm7cjp939y6vvvmrq87d66p15r52dl6znf2dyaqlcgs";
+    };
+
+  };
+
   leather = callPackage ../development/python-modules/leather { };
 
   libais = callPackage ../development/python-modules/libais { };
@@ -7993,6 +8059,15 @@ in {
     };
   };
 
+  jsonrpc = buildPythonPackage rec {
+    name = "jsonrpc-1.2";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/j/jsonrpc/${name}.tar.gz";
+      sha256 = "03zh9mccvy2awi0bwlf2di69apqd2h8aqd8qjr1w53zh5gxd98rz";
+    };
+  };
+
   jsonrpclib = buildPythonPackage rec {
     name = "jsonrpclib-${version}";
     version = "0.1.7";
@@ -8349,6 +8424,15 @@ in {
     };
   };
 
+  miniupnpc = buildPythonPackage rec {
+    name = "miniupnpc-1.9";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/m/miniupnpc/${name}.tar.gz";
+      sha256 = "19mw32vhnvaizmgzp6nmivhgdyr8mv74ppm4ydkfb39y8k2kb2s9";
+    };
+  };
+
   mwlib = buildPythonPackage rec {
     version = "0.15.15";
     name = "mwlib-${version}";
@@ -9937,6 +10021,24 @@ in {
     };
   };
 
+  seccure = buildPythonPackage rec {
+    name = "seccure-0.3.2";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/s/seccure/${name}.tar.gz";
+      sha256 = "0801l9jgl2j32vxfwzczha9h8l84smp3mwhv4yscjcph1fq9rdh3";
+    };
+
+    propagatedBuildInputs = with self; [
+      six
+      pycrypto
+      gmpy
+    ];
+
+    doCheck = false;
+  };
+
+
   substanced = buildPythonPackage rec {
     # no release yet
     rev = "089818bc61c3dc5eca023254e37a280b041ea8cc";
@@ -22265,6 +22367,18 @@ in {
 
   requests_oauthlib = callPackage ../development/python-modules/requests-oauthlib.nix { };
 
+  requests-futures = buildPythonPackage rec {
+    name = "requests-futures-0.9.7";
+
+    propagatedBuildInputs = with self; [ requests futures ];
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/r/requests-futures/${name}.tar.gz";
+      sha256 = "1bbvx99dnkh9cqbmhs4c1yvb4aiffi3c2nfyqngc5ymnh0s2rjm9";
+    };
+
+  };
+
   requests_toolbelt = buildPythonPackage rec {
     version = "0.7.1";
     name = "requests-toolbelt-${version}";
@@ -23155,6 +23269,15 @@ in {
     };
   };
 
+  txJSON-RPC = buildPythonPackage rec {
+    name = "txJSON-RPC-0.5";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/t/txJSON-RPC/${name}.tar.gz";
+      sha256 = "149ihgfmgm7hq4f08zkjcxzcqh9vcfsjrlmwpx10dqz9x5rn37ng";
+    };
+    propagatedBuildInputs = with self; [ six twisted ];
+  };
+
   typing = buildPythonPackage rec {
     name = "typing-${version}";
     version = "3.5.3.0";
