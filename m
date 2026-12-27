From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tempora_lgc: set __structuredAttrs, strictDeps
Date: Sun, 27 Dec 2026 22:57:32 +0000
Message-ID: <608257.patch.f7318119566b@nixpkgs.nixlore.dev>
In-Reply-To: <608257@nixpkgs.nixlore.dev>
References: <608257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608257/commits/f7318119566b5a74ff6605554204c3f14af5f3a7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tempora_lgc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/tempora_lgc/package.nix b/pkgs/by-name/te/tempora_lgc/package.nix
index 6e353fe90464..090f8f848f0d 100644
--- a/pkgs/by-name/te/tempora_lgc/package.nix
+++ b/pkgs/by-name/te/tempora_lgc/package.nix
@@ -7,6 +7,9 @@
 stdenv.mkDerivation (finalAttrs: {
   name = "tempora-lgc";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   srcs = [
     (fetchurl {
       url = "http://www.ttfotf.com/download-font/tempora-lgc-unicode-bold-italic.otf";
