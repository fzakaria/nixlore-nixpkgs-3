From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] - make 'platforms' empty to prohibit building on hydra.
Date: Sun, 14 Oct 2012 04:28:06 +0000
Message-ID: <151.patch.64697f5a9f46@nixpkgs.nixlore.dev>
In-Reply-To: <151@nixpkgs.nixlore.dev>
References: <151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151/commits/64697f5a9f469c23c2b47466e38f369adc885985
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index ba8179d395d7..7d5343213d18 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation {
       '';
           
     homepage = http://zfsonlinux.org/;
-    platforms = stdenv.lib.platforms.linux;
     license = stdenv.lib.licenses.cddl;
     maintainers = with stdenv.lib.maintainers; [ jcumming ];
   };
