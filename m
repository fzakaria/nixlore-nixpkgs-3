From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/36] deepin.dde-polkit-agent: deprecate dcombobox.h header
Date: Sun, 16 Dec 2018 19:09:51 +0000
Message-ID: <52403.patch.90218e46c334@nixpkgs.nixlore.dev>
In-Reply-To: <52403@nixpkgs.nixlore.dev>
References: <52403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52403/commits/90218e46c3344e4307a0109fd14ba8863ffcfd93
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/dde-polkit-agent/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/deepin/dde-polkit-agent/default.nix b/pkgs/desktops/deepin/dde-polkit-agent/default.nix
index e5d1df6d53b5..e4f0c35dd43c 100644
--- a/pkgs/desktops/deepin/dde-polkit-agent/default.nix
+++ b/pkgs/desktops/deepin/dde-polkit-agent/default.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation rec {
 
     sed -i pluginmanager.cpp \
       -e "s,/usr/lib/polkit-1-dde/plugins,/run/current-system/sw/lib/polkit-1-dde/plugins,"
+
+    # Deprecate dcombobox.h header
+    sed -i 's|dcombobox.h|QComboBox|' AuthDialog.h
   '';
 
   passthru.updateScript = deepin.updateScript { inherit name; };
