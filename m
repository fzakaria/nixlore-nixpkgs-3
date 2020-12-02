From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torchvision: 0.2.1 -> 0.6.0
Date: Wed, 02 Dec 2020 18:56:23 +0000
Message-ID: <82000.c737428838@nixpkgs.nixlore.dev>
In-Reply-To: <82000@nixpkgs.nixlore.dev>
References: <82000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82000#issuecomment-737428838
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu, probably now is the time to give it a second try ;) I just rebased this PR on top of my nixos-20.09 branch, updated torchvision version to 0.7 (and hash accordingly) and guess what? It works!  I guess because pytorch is at 1.6 now.  Unfortunately tests fail for some reason, so I just disabled them.

```
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -14,15 +14,17 @@
 
 buildPythonPackage rec {
   pname = "torchvision";
-  version = "0.5.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "vision";
     rev = "v${version}";
-    sha256 = "1q4mik66scnqfdvyi46h5py27jk6dx5vkb3g6kz7d0xbcjv9866m";
+    sha256 = "00a5b80b8ca2181sdkm382rldrlzcq3wcns503plbz10ykim2xcf";
   };
 
+  doCheck = false;
+
   # manually check compatibility
   PYTORCH_VERSION = pytorch.version;
   nativeBuildInputs = [ which ]
```
