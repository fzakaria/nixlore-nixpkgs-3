From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] migmix: set structuredAttrs, strictDeps
Date: Sun, 27 Dec 2026 22:43:43 +0000
Message-ID: <608255.patch.4aff927f91d4@nixpkgs.nixlore.dev>
In-Reply-To: <608255@nixpkgs.nixlore.dev>
References: <608255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608255/commits/4aff927f91d4e18208dbfce10fdaf6584f11f658
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/migmix/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mi/migmix/package.nix b/pkgs/by-name/mi/migmix/package.nix
index 46c03b39552f..7a147a85d7a5 100644
--- a/pkgs/by-name/mi/migmix/package.nix
+++ b/pkgs/by-name/mi/migmix/package.nix
@@ -9,6 +9,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "migmix";
   version = "20150712";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   srcs = [
     (fetchzip {
       url = "mirror://osdn/mix-mplus-ipa/63544/migmix-1p-${finalAttrs.version}.zip";
