From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/development/tools/analysis/hopper/default.nix
Date: Tue, 12 Mar 2019 00:31:51 +0000
Message-ID: <57474.patch.15aa7617daf9@nixpkgs.nixlore.dev>
In-Reply-To: <57474@nixpkgs.nixlore.dev>
References: <57474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57474/commits/15aa7617daf9a77090c000d0c019e84503055103
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Luis-Hebendanz <22085373+Luis-Hebendanz@users.noreply.github.com>
---
 pkgs/development/tools/analysis/hopper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
index e9995f19cc1c..6b404873789a 100644
--- a/pkgs/development/tools/analysis/hopper/default.nix
+++ b/pkgs/development/tools/analysis/hopper/default.nix
@@ -3,7 +3,7 @@
 stdenv.mkDerivation rec {
   name    = "hopper-${version}";
   version = "4.5.7";
-  rev = "v4";
+  rev = "v{lib.versions.major version}";
 
   src = fetchurl {
     url = "https://d2ap6ypl1xbe4k.cloudfront.net/Hopper-${rev}-${version}-Linux.pkg.tar.xz";
