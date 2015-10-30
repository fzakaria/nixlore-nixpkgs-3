From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] propagated kross dependencies
Date: Fri, 30 Oct 2015 21:46:53 +0000
Message-ID: <10731.patch.dcf9735d08aa@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/dcf9735d08aa785955bca2045bdf4c47d95978fa
X-GitHub-Login: ttuegel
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
