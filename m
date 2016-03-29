From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/35] gnome-pomodoro: old-git-rev -> 0.11.2
Date: Tue, 29 Mar 2016 08:33:36 +0000
Message-ID: <14290.patch.545d7d522037@nixpkgs.nixlore.dev>
In-Reply-To: <14290@nixpkgs.nixlore.dev>
References: <14290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14290/commits/545d7d5220374c9418a69557aedc1184d9b0d4f0
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.20/misc/pomodoro/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.20/misc/pomodoro/default.nix b/pkgs/desktops/gnome-3/3.20/misc/pomodoro/default.nix
index ec8b6c622289..880e0c52c1ae 100644
--- a/pkgs/desktops/gnome-3/3.20/misc/pomodoro/default.nix
+++ b/pkgs/desktops/gnome-3/3.20/misc/pomodoro/default.nix
@@ -4,14 +4,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  rev = "4844fada548ba4d30e1441e063565f9e46334ffd";
-  name = "gnome-shell-pomodoro-${gnome3.version}-${rev}";
+  version = "0.11.2";
+  name = "gnome-shell-pomodoro-${version}";
 
   src = fetchFromGitHub {
       owner = "codito";
       repo = "gnome-pomodoro";
-      rev = "${rev}";
-      sha256 = "11vqlz0gcvrvf87hwwxvpw3lv50ail16nlynlzkqfd2dac028mag";
+      rev = "${version}";
+      sha256 = "0x656drq8vnvdj1x6ghnglgpa0z8yd2yj9dh5iqprwjv0z3qkw4l";
   };
 
   configureScript = ''./autogen.sh'';
