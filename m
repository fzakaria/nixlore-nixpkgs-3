From: "Isaac Shapira" <fresheyeball@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/tools/sauce-connect/default.nix
Date: Wed, 03 Jul 2019 18:49:26 +0000
Message-ID: <64261.patch.a75cab187a68@nixpkgs.nixlore.dev>
In-Reply-To: <64261@nixpkgs.nixlore.dev>
References: <64261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64261/commits/a75cab187a68ef549b775d2b64086344b4e356d1
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/tools/sauce-connect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/sauce-connect/default.nix b/pkgs/development/tools/sauce-connect/default.nix
index 19cc14cd09b6..6637b07d611e 100644
--- a/pkgs/development/tools/sauce-connect/default.nix
+++ b/pkgs/development/tools/sauce-connect/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
   name = "sauce-connect-${version}";
   version = "4.5.4";
 
-  src = fetchurl (
+   src = with stdenv.hostPlatform; fetchurl (
     if stdenv.hostPlatform.system == "x86_64-linux" then {
       url = "https://saucelabs.com/downloads/sc-${version}-linux.tar.gz";
       sha256 = "1w8fw47q4bzpk5jfagmc0cbp69jdd6jcv2xl1gx91cbp7xd8mcbf";
