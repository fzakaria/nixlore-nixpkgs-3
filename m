From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate: erroneously builds binary as library
Date: Sat, 06 Jul 2019 15:52:47 +0000
Message-ID: <64313.c508936032@nixpkgs.nixlore.dev>
In-Reply-To: <64313@nixpkgs.nixlore.dev>
References: <64313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64313#issuecomment-508936032
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir, with the following patch to way-cooler `nox-review wip` succeeds as well.
```diff
diff --git a/pkgs/applications/window-managers/way-cooler/crates-io.nix b/pkgs/applications/window-managers/way-cooler/crates-io.nix
index 9dbd367a67f..4fe0004e658 100644
--- a/pkgs/applications/window-managers/way-cooler/crates-io.nix
+++ b/pkgs/applications/window-managers/way-cooler/crates-io.nix
@@ -107,16 +107,16 @@ rec {


 # end
-# c_vec-1.2.1
+# c_vec-1.3.3

-  crates.c_vec."1.2.1" = deps: { features?(features_.c_vec."1.2.1" deps {}) }: buildRustCrate {
+  crates.c_vec."1.3.3" = deps: { features?(features_.c_vec."1.3.3" deps {}) }: buildRustCrate {
     crateName = "c_vec";
-    version = "1.2.1";
+    version = "1.3.3";
     authors = [ "Guillaume Gomez <guillaume1.gomez@gmail.com>" ];
-    sha256 = "15gm72wx9kd0n51454i58rmpkmig8swghrj2440frxxi9kqg97xd";
+    sha256 = "18x52cdv2gh5lfi9z3pdcrhk56qwjsy28p5w5183rb58rv3nr94c";
   };
-  features_.c_vec."1.2.1" = deps: f: updateFeatures f (rec {
-    c_vec."1.2.1".default = (f.c_vec."1.2.1".default or true);
+  features_.c_vec."1.3.3" = deps: f: updateFeatures f (rec {
+    c_vec."1.3.3".default = (f.c_vec."1.3.3".default or true);
   }) [];


diff --git a/pkgs/applications/window-managers/way-cooler/way-cooler.nix b/pkgs/applications/window-managers/way-cooler/way-cooler.nix
index 28a327f1c13..4d8bdef577c 100644
--- a/pkgs/applications/window-managers/way-cooler/way-cooler.nix
+++ b/pkgs/applications/window-managers/way-cooler/way-cooler.nix
@@ -16,9 +16,9 @@ rec {
   deps.bitflags."0.7.0" = {};
   deps.bitflags."0.9.1" = {};
   deps.bitflags."1.0.4" = {};
-  deps.c_vec."1.2.1" = {};
+  deps.c_vec."1.3.3" = {};
   deps.cairo_rs."0.2.0" = {
-    c_vec = "1.2.1";
+    c_vec = "1.3.3";
     cairo_sys_rs = "0.4.0";
     glib = "0.3.1";
     glib_sys = "0.4.0";
```
