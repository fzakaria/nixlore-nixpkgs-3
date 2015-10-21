From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] propagated kross dependencies
Date: Wed, 21 Oct 2015 14:30:30 +0000
Message-ID: <10514.patch.ed959f5f8393@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514/commits/ed959f5f839315799fe6875f5a6994114f1f2ed5
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.4/kdeplasma-addons.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/plasma-5.4/kdeplasma-addons.nix b/pkgs/desktops/plasma-5.4/kdeplasma-addons.nix
index 0d11a29c4231..a6f574d9d662 100644
--- a/pkgs/desktops/plasma-5.4/kdeplasma-addons.nix
+++ b/pkgs/desktops/plasma-5.4/kdeplasma-addons.nix
@@ -12,7 +12,9 @@ plasmaPackage {
   ];
   buildInputs = [
     ibus kconfig kconfigwidgets kcoreaddons kcmutils
-    knewstuff kross krunner kservice kunitconversion plasma-framework
+    knewstuff krunner kservice kunitconversion plasma-framework
+  ];
+  propagatedBuildInputs = [
+    kdelibs4support kio kross qtdeclarative qtx11extras
   ];
-  propagatedBuildInputs = [ kdelibs4support kio qtdeclarative qtx11extras ];
 }
