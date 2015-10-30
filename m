From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] plasma-workspace: fix screen locker
Date: Fri, 30 Oct 2015 21:47:45 +0000
Message-ID: <10731.patch.b4af2259e218@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/b4af2259e218cdc39e050ae5f2d2c1c315afb1a1
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.4/plasma-workspace/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix b/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
index 0b4e4165ae6c..85f38b24e8cc 100644
--- a/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
+++ b/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
@@ -55,5 +55,9 @@ plasmaPackage rec {
     wrapQtProgram "$out/bin/kuiserver5"
     wrapQtProgram "$out/bin/krunner"
     wrapQtProgram "$out/bin/plasmashell"
+
+    wrapQtProgram "$out/lib/libexec/drkonqi"
+    wrapQtProgram "$out/lib/libexec/kscreenlocker_greet"
+    rm "$out/lib/libexec/startplasma"
   '';
 }
