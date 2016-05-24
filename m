From: "Leo Famulari" <leo@famulari.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: Update to 0.13.2. Update legacy version to 0.12.25
Date: Tue, 24 May 2016 16:54:34 +0000
Message-ID: <15674.patch.42a53b403d7e@nixpkgs.nixlore.dev>
In-Reply-To: <15674@nixpkgs.nixlore.dev>
References: <15674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15674/commits/42a53b403d7e7bf03d120fe63b27eb9172ab3be8
X-GitHub-Login: lfam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* pkgs/top-level/go-packages.nix (syncthing): Update to 0.13.2.
(syncthing-011): Replace with ...
(syncthing-012): ... this.
* pkgs/top-level/all-packages.nix: Adjust accordingly.
---
 pkgs/top-level/all-packages.nix |  2 +-
 pkgs/top-level/go-packages.nix  | 12 ++++++------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f9e0701ca79..29115e02e97e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14191,7 +14191,7 @@ in
   symlinks = callPackage ../tools/system/symlinks { };
 
   syncthing = go15Packages.syncthing.bin // { outputs = [ "bin" ]; };
-  syncthing011 = go15Packages.syncthing011.bin // { outputs = [ "bin" ]; };
+  syncthing012 = go15Packages.syncthing012.bin // { outputs = [ "bin" ]; };
 
   # linux only by now
   synergy = callPackage ../applications/misc/synergy { };
diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 4045ba841b25..bb0eeeabe92b 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -3723,11 +3723,11 @@ let
   };
 
   syncthing = buildFromGitHub rec {
-    version = "0.12.23";
+    version = "0.13.2";
     rev = "v${version}";
     owner = "syncthing";
     repo = "syncthing";
-    sha256 = "0v8343k670ncjfd25hzhyfi87cz46k57rmv6pf30v7iclfhpmy1s";
+    sha256 = "1n56a92r1sny5ilcwcvcid5wdlr0wzryppfz1isqn38gs9zplip7";
     buildFlags = [ "-tags noupgrade,release" ];
     disabled = isGo14;
     buildInputs = [
@@ -3740,14 +3740,14 @@ let
     '';
   };
 
-  syncthing011 = buildFromGitHub rec {
-    version = "0.11.26";
+  syncthing012 = buildFromGitHub rec {
+    version = "0.12.25";
     rev = "v${version}";
     owner = "syncthing";
     repo = "syncthing";
-    sha256 = "0c0dcvxrvjc84dvrsv90790aawkmavsj9bwp8c6cd6wrwj3cp9lq";
+    sha256 = "108w7gvm3nbbsgp3h5p84fj4ba0siaz932i7yyryly486gzvpm43";
     buildInputs = [
-      go-lz4 du luhn xdr snappy ratelimit osext syncthing-protocol011
+      go-lz4 du luhn xdr snappy ratelimit osext
       goleveldb suture qart crypto net text
     ];
     postPatch = ''
