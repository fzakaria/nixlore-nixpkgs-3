From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kconfig-frontends: don't disable format hardening, doesn't seem needed
Date: Sat, 08 Sep 2018 00:39:48 +0000
Message-ID: <46351.patch.4fcf281e536f@nixpkgs.nixlore.dev>
In-Reply-To: <46351@nixpkgs.nixlore.dev>
References: <46351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46351/commits/4fcf281e536f2690f4c69f4019d3ee3b30a3e7b5
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/kconfig-frontends/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/misc/kconfig-frontends/default.nix b/pkgs/development/tools/misc/kconfig-frontends/default.nix
index 8a49465a8c2f..bceb15f11659 100644
--- a/pkgs/development/tools/misc/kconfig-frontends/default.nix
+++ b/pkgs/development/tools/misc/kconfig-frontends/default.nix
@@ -13,8 +13,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ bison flex gperf ncurses pythonPackages.python pythonPackages.wrapPython ];
 
-  hardeningDisable = [ "format" ];
-
   configureFlags = [
     "--enable-frontends=conf,mconf,nconf"
   ];
