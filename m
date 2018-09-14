From: "haslersn" <haslersn@fius.informatik.uni-stuttgart.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! mkspiffs: init at 0.2.3
Date: Fri, 14 Sep 2018 21:11:47 +0000
Message-ID: <46674.patch.1c0d44a56e11@nixpkgs.nixlore.dev>
In-Reply-To: <46674@nixpkgs.nixlore.dev>
References: <46674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46674/commits/1c0d44a56e11c736b49a7036c7adf89236cb69a4
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `platforms = platforms.linux` since it doesn't build on darwin
---
 pkgs/tools/filesystems/mkspiffs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/mkspiffs/default.nix b/pkgs/tools/filesystems/mkspiffs/default.nix
index 02b160f2cebf..48f13925ab08 100644
--- a/pkgs/tools/filesystems/mkspiffs/default.nix
+++ b/pkgs/tools/filesystems/mkspiffs/default.nix
@@ -27,5 +27,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     homepage = https://github.com/igrr/mkspiffs;
     maintainers = with maintainers; [ haslersn ];
+    platforms = platforms.linux;
   };
 }
