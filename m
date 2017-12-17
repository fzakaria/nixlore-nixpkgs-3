From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] trezor-agent: support qt pinentry on non-ttys
Date: Sun, 17 Dec 2017 20:23:56 +0000
Message-ID: <32773.patch.da6b9b277e00@nixpkgs.nixlore.dev>
In-Reply-To: <32773@nixpkgs.nixlore.dev>
References: <32773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32773/commits/da6b9b277e005ce03427b823594df8661cc93ed2
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for the system service
---
 pkgs/top-level/python-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fbdbbec28451..3801d4dd2ceb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22403,6 +22403,12 @@ EOF
       mnemonic semver unidecode pyqt5 pkgs.which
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
