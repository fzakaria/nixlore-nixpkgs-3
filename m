From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] gnome-decoder: 0.9.1 -> 0.10.0
Date: Thu, 24 Dec 2026 09:41:24 +0000
Message-ID: <606832.patch.cfd86ad7de88@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/cfd86ad7de88d02318e7469f35a0229d68eea69d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094124.bdbXiUHNT7Bc7PCVVgUkgd-IuKUmtNT5gmA1oFq10m4@z>

changelog: https://gitlab.gnome.org/World/decoder/-/releases/0.10.0

diff: https://gitlab.gnome.org/World/decoder/-/compare/0.9.1...0.10.0?from_project_id=13930
(cherry picked from commit 1a95a88ea0135d19595da1ad8e26ac87ce0c2f2a)
---
 pkgs/by-name/gn/gnome-decoder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-decoder/package.nix b/pkgs/by-name/gn/gnome-decoder/package.nix
index e231ff41a817..dde95c422c97 100644
--- a/pkgs/by-name/gn/gnome-decoder/package.nix
+++ b/pkgs/by-name/gn/gnome-decoder/package.nix
@@ -23,19 +23,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-decoder";
-  version = "0.9.1";
+  version = "0.10.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "decoder";
     tag = finalAttrs.version;
-    hash = "sha256-ZYjln/s3WVSacugSK3aB6LeIpaqSy0T2cMqHoV4ge9A=";
+    hash = "sha256-ciyTka7I4hmlMNwKmH7sKixCil/oPx3E6+ukxLl4gTw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-0koEJg/VZtFNxfuUaYv6iooHRQ1qxTeJDcTbC4giZhI=";
+    hash = "sha256-+MWXoqTRN2xkOJ9PZvBg+c59H89ug5xxH99MBfvADTc=";
   };
 
   nativeBuildInputs = [
