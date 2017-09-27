From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] trezor-agent: support qt pinentry on non-ttys
Date: Wed, 27 Sep 2017 04:12:56 +0000
Message-ID: <29831.patch.3a31f76e0e15@nixpkgs.nixlore.dev>
In-Reply-To: <29831@nixpkgs.nixlore.dev>
References: <29831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29831/commits/3a31f76e0e155b83dd952275d204f654f811ae0c
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for the system service
---
 pkgs/top-level/python-packages.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e1d8ab192455..f940c93fd715 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25813,9 +25813,15 @@ EOF
 
     propagatedBuildInputs = with self; [
       trezor libagent ecdsa ed25519
-      mnemonic semver unidecode
+      mnemonic semver unidecode pyqt5
     ];
 
+    postFixup = ''
+      # fix for qt pinentry in non-tty environments such as systemd services
+      wrapProgram $out/bin/trezor-gpg-agent \
+        --set QT_QPA_PLATFORM_PLUGIN_PATH "${pkgs.qt59.qtbase.bin}/lib/qt-5.9/plugins/platforms/"
+    '';
+
     meta = {
       description = "Using Trezor as hardware SSH agent";
       homepage = https://github.com/romanz/trezor-agent;
