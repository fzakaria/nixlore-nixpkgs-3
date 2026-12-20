From: "Gabriel Matozo" <gabrielmatozo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] gronx: 0.4.2 -> 0.4.3
Date: Sun, 20 Dec 2026 13:43:55 +0000
Message-ID: <605067.patch.371a73857d49@nixpkgs.nixlore.dev>
In-Reply-To: <605067@nixpkgs.nixlore.dev>
References: <605067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605067/commits/371a73857d491082630da7a7f8e8ec94e054c1f9
X-GitHub-Login: GabrielMatozo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134355.sdGlf6W4aUl5Eovr4W2UCmC6GrlPUfkdHQyMQCLHLpM@z>

---
 pkgs/by-name/gr/gronx/Cargo.lock  | 3 ++-
 pkgs/by-name/gr/gronx/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gronx/Cargo.lock b/pkgs/by-name/gr/gronx/Cargo.lock
index e1dee896bbc9..6d5ae65d0269 100644
--- a/pkgs/by-name/gr/gronx/Cargo.lock
+++ b/pkgs/by-name/gr/gronx/Cargo.lock
@@ -199,12 +199,13 @@ dependencies = [
 
 [[package]]
 name = "gronx"
-version = "0.4.2"
+version = "0.4.3"
 dependencies = [
  "clap",
  "clap_complete",
  "clap_mangen",
  "regex",
+ "serde",
  "serde_json",
  "unicode-ident",
  "ureq",
diff --git a/pkgs/by-name/gr/gronx/package.nix b/pkgs/by-name/gr/gronx/package.nix
index 00cf21976509..dcc03d4553c4 100644
--- a/pkgs/by-name/gr/gronx/package.nix
+++ b/pkgs/by-name/gr/gronx/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gronx";
-  version = "0.4.2";
+  version = "0.4.3";
 
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "GabrielMatozo";
     repo = "gronx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wm/0RV/1LBIhyQpCS3klGaScPesFXqf2uPkFjfZASOA=";
+    hash = "sha256-+JqVe4fOqd4SPIDUYIj8hRP3p5nfFs3odG1z3uxKt0c=";
   };
 
   cargoLock.lockFile = ./Cargo.lock;
