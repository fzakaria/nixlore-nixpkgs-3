From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nafees: set __structuredAttrs, strictDeps
Date: Sun, 20 Dec 2026 00:45:41 +0000
Message-ID: <604869.patch.40a4adb62c1a@nixpkgs.nixlore.dev>
In-Reply-To: <604869@nixpkgs.nixlore.dev>
References: <604869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604869/commits/40a4adb62c1a6bb829cb1933cda465bf62f424b4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nafees/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/na/nafees/package.nix b/pkgs/by-name/na/nafees/package.nix
index bc19383e0a56..b463063d3249 100644
--- a/pkgs/by-name/na/nafees/package.nix
+++ b/pkgs/by-name/na/nafees/package.nix
@@ -9,6 +9,9 @@
 stdenv.mkDerivation {
   name = "nafees";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   srcs = [
     (fetchurl {
       url = "http://www.cle.org.pk/Downloads/localization/fonts/NafeesNastaleeq/Nafees_Nastaleeq_v1.02.zip";
