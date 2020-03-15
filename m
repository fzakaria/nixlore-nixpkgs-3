From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fixup! xmage: init at 1.4.42V6
Date: Sun, 15 Mar 2020 13:12:06 +0000
Message-ID: <82655.patch.ecf7c89ea2f5@nixpkgs.nixlore.dev>
In-Reply-To: <82655@nixpkgs.nixlore.dev>
References: <82655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82655/commits/ecf7c89ea2f53a079f6b6432b5b88bb6a4b7e1b1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xmage/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/xmage/default.nix b/pkgs/games/xmage/default.nix
index 3f449600215a..242b7edc3c51 100644
--- a/pkgs/games/xmage/default.nix
+++ b/pkgs/games/xmage/default.nix
@@ -28,5 +28,11 @@ EOS
     chmod +x $out/bin/xmage
   '';
 
+  meta = with stdenv.lib; {
+    description = "Magic Another Game Engine";
+    license = licenses.mit;
+    maintainers = with maintainers; [ matthiasbeyer ];
+  };
+
 }
 
