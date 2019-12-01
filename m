From: "BananchickPasha" <smidy999green@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] added meta to athame-zsh
Date: Sun, 01 Dec 2019 21:21:10 +0000
Message-ID: <74804.patch.e616cfb65ec2@nixpkgs.nixlore.dev>
In-Reply-To: <74804@nixpkgs.nixlore.dev>
References: <74804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74804/commits/e616cfb65ec28645e17342941bd658e53ec6ac7d
X-GitHub-Login: BananchickPasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 pkgs/shells/zsh/athame-zsh.nix  | 7 +++++++
 2 files changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fd7d8e314c34..6a51fd5f1265 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7670,4 +7670,9 @@
     githubId = 52650;
     name = "Marc Busqué";
   };
+  bananPasha = {
+    name = "Pavlo Vlasenko";
+    email = "smidy999green@gmail.com";
+    github = "BananchickPasha";
+  };
 }
diff --git a/pkgs/shells/zsh/athame-zsh.nix b/pkgs/shells/zsh/athame-zsh.nix
index 58e97d998826..81153162cc95 100644
--- a/pkgs/shells/zsh/athame-zsh.nix
+++ b/pkgs/shells/zsh/athame-zsh.nix
@@ -31,4 +31,11 @@ zsh.overrideAttrs(o: {
     #sed -i 's|-Wl,-rpath,$(libdir) ||g' support/shobj-conf
     patch -p1 -i ${athame}/zsh.patch
     '';
+  meta = with stdenv.lib; {
+    description = "Athame patches zsh to add full Vim support by routing your keystrokes through an actual Vim process.";
+    homepage = https://github.com/ardagnir/athame;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ bananPasha ];
+  };
 })
