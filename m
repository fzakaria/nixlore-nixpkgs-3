From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] - add back the plaform, as it is permitted to distribute the binary kernel modules. See https://github.com/NixOS/nixpkgs/pull/145
Date: Sun, 14 Oct 2012 04:28:09 +0000
Message-ID: <151.patch.4cb23f3cfc05@nixpkgs.nixlore.dev>
In-Reply-To: <151@nixpkgs.nixlore.dev>
References: <151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151/commits/4cb23f3cfc054d4822c94d7ea424ae2227cb4340
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 6b5364e59a48..890ed4e5afd3 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation {
       '';
     homepage = http://zfsonlinux.org/;
     license = stdenv.lib.licenses.cddl;
+    platforms = stdenv.lib.platforms.linux;
     maintainers = with stdenv.lib.maintainers; [ jcumming ];
   };
 }
