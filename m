From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] masterpdfeditor: fix platform (amd64 only)
Date: Mon, 31 Jul 2017 06:54:33 +0000
Message-ID: <27790.patch.e4913c2d303c@nixpkgs.nixlore.dev>
In-Reply-To: <27790@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790/commits/e4913c2d303cb58cc8d31abf0854d3b332fa62de
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/masterpdfeditor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/masterpdfeditor/default.nix b/pkgs/applications/misc/masterpdfeditor/default.nix
index 2d2fd2c7bed7..764d400820d6 100644
--- a/pkgs/applications/misc/masterpdfeditor/default.nix
+++ b/pkgs/applications/misc/masterpdfeditor/default.nix
@@ -47,7 +47,7 @@
         description = "Master PDF Editor";
         homepage = "https://code-industry.net/free-pdf-editor/";
         license = licenses.unfreeRedistributable;
-        platforms = platforms.linux;
+        platforms = with platforms; [ "x86_64-linux" ];
         maintainers = with maintainers; [ cmcdragonkai flokli ];
       };
     }
