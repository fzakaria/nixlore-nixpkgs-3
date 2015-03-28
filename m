From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix platforms attribute for 'cpulimit' expression.
Date: Sat, 28 Mar 2015 19:08:26 +0000
Message-ID: <7050.patch.424188e6b61c@nixpkgs.nixlore.dev>
In-Reply-To: <7050@nixpkgs.nixlore.dev>
References: <7050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7050/commits/424188e6b61c56236cfae171334f4c2619510c09
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cpulimit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/cpulimit/default.nix b/pkgs/tools/misc/cpulimit/default.nix
index 490d97cff2e9..8ae137bbd899 100644
--- a/pkgs/tools/misc/cpulimit/default.nix
+++ b/pkgs/tools/misc/cpulimit/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     homepage = "http://limitcpu.sourceforge.net/";
     description = "A tool to throttle the CPU usage of programs";
-    platforms = with platforms; [linux freebsd darwin];
+    platforms = with platforms; linux ++ freebsd ++ darwin;
     license = licenses.gpl2;
     maintainer = [maintainers.rycee];
   };
