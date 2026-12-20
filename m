From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] meslo-lg: set __structuredAttrs, strictDeps
Date: Sun, 20 Dec 2026 00:59:11 +0000
Message-ID: <604877.patch.543b8b353602@nixpkgs.nixlore.dev>
In-Reply-To: <604877@nixpkgs.nixlore.dev>
References: <604877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604877/commits/543b8b35360215a808ac6c8c0da950360842de63
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meslo-lg/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/me/meslo-lg/package.nix b/pkgs/by-name/me/meslo-lg/package.nix
index 0ed13b2c76c9..d9e6b2a8544c 100644
--- a/pkgs/by-name/me/meslo-lg/package.nix
+++ b/pkgs/by-name/me/meslo-lg/package.nix
@@ -9,6 +9,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "meslo-lg";
   version = "1.2.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   srcs = [
     (fetchurl {
       url = "https://raw.githubusercontent.com/andreberg/Meslo-Font/09a431d546d211130352c28eb0466e5d7d5aeaf0/dist/v${finalAttrs.version}/Meslo%20LG%20v${finalAttrs.version}.zip";
