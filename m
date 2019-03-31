From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/34] deepin.dde-polkit-agent: deprecate dcombobox.h header
Date: Sun, 31 Mar 2019 20:05:13 +0000
Message-ID: <58634.patch.45f6c5dfe8b3@nixpkgs.nixlore.dev>
In-Reply-To: <58634@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634/commits/45f6c5dfe8b334fa9cc83f524b42525abf0986b4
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
