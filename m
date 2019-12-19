From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hplip: add dbus-python to the deps
Date: Thu, 19 Dec 2019 00:46:12 +0000
Message-ID: <75910.patch.821d50e3042e@nixpkgs.nixlore.dev>
In-Reply-To: <75910@nixpkgs.nixlore.dev>
References: <75910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75910/commits/821d50e3042ee4a9302262faae8f6586cd16320d
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/hplip/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
index 39efd0998dc6..d81032ef270f 100644
--- a/pkgs/misc/drivers/hplip/default.nix
+++ b/pkgs/misc/drivers/hplip/default.nix
@@ -75,6 +75,7 @@ python3Packages.buildPythonApplication {
     reportlab
     usbutils
     sip
+    dbus-python
   ] ++ stdenv.lib.optionals withQt5 [
     pyqt5
     enum-compat
