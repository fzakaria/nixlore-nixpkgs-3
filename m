From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] plasma-workspace: fix screen locker
Date: Wed, 21 Oct 2015 14:31:22 +0000
Message-ID: <10514.patch.58acc8f7e5bc@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514/commits/58acc8f7e5bc50970fcd8301c010437fe85adc10
X-GitHub-Login: aborsu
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
