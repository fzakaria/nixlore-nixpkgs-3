From: "roxma" <roxma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix proxychains ld flags
Date: Fri, 25 Nov 2016 02:15:47 +0000
Message-ID: <20355.c262867638@nixpkgs.nixlore.dev>
In-Reply-To: <20355@nixpkgs.nixlore.dev>
References: <20355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20355#issuecomment-262867638
X-GitHub-Login: roxma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply.

I tried using the specific commit as a patch. It does not work as expected for me.

```diff
b/pkgs/tools/networking/proxychains/default.nix
index ed19f9d..75acf23 100644
--- a/pkgs/tools/networking/proxychains/default.nix
+++ b/pkgs/tools/networking/proxychains/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub } :
+{ stdenv, fetchpatch, fetchFromGitHub } :
 stdenv.mkDerivation rec {
   name = "proxychains-${version}";
   version = "4.2.0";
@@ -16,4 +16,12 @@ stdenv.mkDerivation rec {
     license = stdenv.lib.licenses.gpl2Plus;
     platforms = stdenv.lib.platforms.linux;
   };
+
+  patches = [
+    (fetchpatch { /* glibmm 2.50 fix */
+     url = https://github.com/haad/proxychains/commit/fb30a834a797c7e1a924f46d6746f3c230298e1d.patch;
+     sha256 = "1viwqm8bd0q696kfr6wjzv2hca25inxw727cyapsjffi1scq6d9c";
+     })
+  ];
+
 }
```

Got an error here `Hunk #1 FAILED at 86.`

```
[roxma@nixos:~/git/nixpkgs/pkgs/tools/networking/proxychains]$ nix-env -f ~/git/nixpkgs -i proxychains
installing ‘proxychains-4.2.0’
these derivations will be built:
  /nix/store/m03ijgpiy17qmw2qqpc425ydlsnk4srj-proxychains-4.2.0.drv
building path(s) ‘/nix/store/1nlijjz70ffah7al1r12c34m2aj2qf3m-proxychains-4.2.0’
unpacking sources
unpacking source archive /nix/store/93584awi5dalhhra43pvk8cpw76w0m6z-proxychains-proxychains-4.2.0-src
source root is proxychains-proxychains-4.2.0-src
patching sources
applying patch /nix/store/gmmx4kx5qpzyp78bvshmxki6hplj974k-fb30a834a797c7e1a924f46d6746f3c230298e1d.patch
patching file Makefile
patching file configure
Hunk #1 FAILED at 86.
1 out of 1 hunk FAILED -- saving rejects to file configure.rej
builder for ‘/nix/store/m03ijgpiy17qmw2qqpc425ydlsnk4srj-proxychains-4.2.0.drv’ failed with exit code 1
error: build of ‘/nix/store/m03ijgpiy17qmw2qqpc425ydlsnk4srj-proxychains-4.2.0.drv’ failed
```
