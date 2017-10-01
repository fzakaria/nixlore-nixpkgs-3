From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bitcoinarmory: build correctly from source, using *our* libs
Date: Sun, 01 Oct 2017 03:33:40 +0000
Message-ID: <29977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29977
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Fixes #29956

To build it correctly, the messy upstream repo requires a patch of:
```
 22 files changed, 63 insertions(+), 68 deletions(-)
```
But a relatively simple one.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @elitak

One issue I’m seeing is this message sometimes on Armory’s stdout/err:
```
-ERROR - : (StringSockets.cpp:351) FcgiSocket::writeAndRead FcgiError: unexpected fcgi header version
```
… but it happens using both the newest libfcgi, and the old version that BitcoinArmory wants. Here’s the patch that uses the old version, in case anyone needs it:
```diff
diff --git a/pkgs/applications/misc/bitcoinarmory/default.nix b/pkgs/applications/misc/bitcoinarmory/default.nix
index 22974a3f57..82dd753272 100644
--- a/pkgs/applications/misc/bitcoinarmory/default.nix
+++ b/pkgs/applications/misc/bitcoinarmory/default.nix
@@ -6,6 +6,27 @@ let
 
   inherit (pythonPackages) mkPythonDerivation pyqt4 psutil twisted;
 
+  #
+  # BitcoinArmory uses an ancient version of libfcgi. With our current
+  # Nixpkgs’ one, the following assertion fails in runtime:
+  #
+  # -ERROR - : (StringSockets.cpp:351) FcgiSocket::writeAndRead FcgiError: unexpected fcgi header version
+  #
+  # Let’s build that ancient version, then:
+  #
+  fcgi1 = stdenv.mkDerivation rec {
+    name = "fcgi-${version}";
+    version = "1.21";
+    nativeBuildInputs = [ pkgconfig autoreconfHook ];
+    src = fetchFromGitHub {
+      owner = "goatpig";
+      repo = "libfcgi";
+      rev = "b00dc69199b34552144e1003a2001a24b13b6e56";
+      sha256 = "1d97k3hjrf3798ks358ycn1v8frykc6f96lf47253m1hcdbp2m3k";
+    };
+    postInstall = "ln -s . $out/include/fastcgi";
+  };
+
 in mkPythonDerivation rec {
 
   name = "bitcoinarmory-${version}";
@@ -48,7 +69,7 @@ in mkPythonDerivation rec {
 
   nativeBuildInputs = [ pkgconfig autoreconfHook ];
 
-  buildInputs = [ swig qt4 fcgi cryptopp lmdb ];
+  buildInputs = [ swig qt4 fcgi1 cryptopp lmdb ];
 
   propagatedBuildInputs = [ pyqt4 psutil twisted ];
 
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29977
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
