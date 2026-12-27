From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tempora_lgc: set __structuredAttrs, strictDeps
Date: Sun, 27 Dec 2026 22:57:31 +0000
Message-ID: <608257.patch.64e81ede77a8@nixpkgs.nixlore.dev>
In-Reply-To: <608257@nixpkgs.nixlore.dev>
References: <608257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608257/commits/64e81ede77a86c7bbc4c291e33ebaac91f9dcdcc
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tempora_lgc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/tempora_lgc/package.nix b/pkgs/by-name/te/tempora_lgc/package.nix
index f95bed1c8033..0e268696cd1b 100644
--- a/pkgs/by-name/te/tempora_lgc/package.nix
+++ b/pkgs/by-name/te/tempora_lgc/package.nix
@@ -7,6 +7,9 @@
 stdenvNoCC.mkDerivation {
   name = "tempora-lgc";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   srcs = [
     (fetchurl {
       url = "http://www.ttfotf.com/download-font/tempora-lgc-unicode-bold-italic.otf";
