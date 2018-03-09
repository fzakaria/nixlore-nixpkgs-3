From: "Eli Flanagan" <eflanagan@innovu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmsu: disable for darwin
Date: Fri, 09 Mar 2018 17:49:51 +0000
Message-ID: <36677.patch.4d1f618b18fe@nixpkgs.nixlore.dev>
In-Reply-To: <36677@nixpkgs.nixlore.dev>
References: <36677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36677/commits/4d1f618b18fe3ca6d5f37068732af7d136f2cced
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling until a solution comes about for osxfuse.
---
 pkgs/tools/filesystems/tmsu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/tmsu/default.nix b/pkgs/tools/filesystems/tmsu/default.nix
index 89e5c0f35f05..359653465059 100644
--- a/pkgs/tools/filesystems/tmsu/default.nix
+++ b/pkgs/tools/filesystems/tmsu/default.nix
@@ -56,6 +56,6 @@ stdenv.mkDerivation rec {
     description = "A tool for tagging your files using a virtual filesystem";
     maintainers = with maintainers; [ pSub ];
     license     = licenses.gpl3;
-    platforms   = platforms.all;
+    platforms   = platforms.linux;
   };
 }
