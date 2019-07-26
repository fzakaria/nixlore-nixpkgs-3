From: "Xavier Vello" <xavier.vello@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluedevil: make bluez-qt a propagatedBuildInputs
Date: Fri, 26 Jul 2019 22:10:41 +0000
Message-ID: <65440.patch.ca5a42b59e3c@nixpkgs.nixlore.dev>
In-Reply-To: <65440@nixpkgs.nixlore.dev>
References: <65440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65440/commits/ca5a42b59e3cef71acd24426c79ed9145fafa209
X-GitHub-Login: xvello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/bluedevil.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/plasma-5/bluedevil.nix b/pkgs/desktops/plasma-5/bluedevil.nix
index b5ff3f5dd05d..791af29fcbc6 100644
--- a/pkgs/desktops/plasma-5/bluedevil.nix
+++ b/pkgs/desktops/plasma-5/bluedevil.nix
@@ -11,4 +11,5 @@ mkDerivation {
     bluez-qt ki18n kio kwindowsystem plasma-framework qtdeclarative kcoreaddons
     kdbusaddons kded kiconthemes knotifications kwidgetsaddons
   ];
+  propagatedBuildInputs = [ bluez-qt ];
 }
