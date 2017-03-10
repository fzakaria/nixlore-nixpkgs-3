From: "Sebastian Hagen" <sh_c_git@memespace.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angband: Fix build by enabling stats frontend.
Date: Fri, 10 Mar 2017 06:40:49 +0000
Message-ID: <23692.patch.05a249f8ee9f@nixpkgs.nixlore.dev>
In-Reply-To: <23692@nixpkgs.nixlore.dev>
References: <23692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23692/commits/05a249f8ee9f2a5606d4b09cf9a7ec84c1a58819
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/angband/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
index 34b31cdf7ec8..0fddf7a66ace 100644
--- a/pkgs/games/angband/default.nix
+++ b/pkgs/games/angband/default.nix
@@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ ncurses5 ];
+  configureFlags = [ "--enable-stats" ];
   installFlags = "bindir=$(out)/bin";
 
   meta = with stdenv.lib; {
