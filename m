From: =?utf-8?q?Milan_P=C3=A4ssler?= <mil@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] deepin.dde-kwin, deepin.startdde: mark as broken
Date: Tue, 07 Apr 2020 03:04:24 +0000
Message-ID: <84542.patch.6c062bfc6c66@nixpkgs.nixlore.dev>
In-Reply-To: <84542@nixpkgs.nixlore.dev>
References: <84542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542/commits/6c062bfc6c66a117c0c56e3c8e7d7fff65445d56
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These will not compile anymore with the latest version of kwin and
upstream development has moved to a private repository.
---
 pkgs/desktops/deepin/dde-kwin/default.nix | 1 +
 pkgs/desktops/deepin/startdde/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/desktops/deepin/dde-kwin/default.nix b/pkgs/desktops/deepin/dde-kwin/default.nix
index ce1a1a8dda03..6f981885187e 100644
--- a/pkgs/desktops/deepin/dde-kwin/default.nix
+++ b/pkgs/desktops/deepin/dde-kwin/default.nix
@@ -133,6 +133,7 @@ mkDerivation rec {
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
 
   meta = with stdenv.lib; {
+    broken = versionAtLeast (versions.majorMinor (getVersion kwindowsystem)) "5.18";
     description = "KWin configuration for Deepin Desktop Environment";
     homepage = "https://github.com/linuxdeepin/dde-kwin";
     license = licenses.gpl3;
diff --git a/pkgs/desktops/deepin/startdde/default.nix b/pkgs/desktops/deepin/startdde/default.nix
index 75b36e85de3c..83846c6c4d3c 100644
--- a/pkgs/desktops/deepin/startdde/default.nix
+++ b/pkgs/desktops/deepin/startdde/default.nix
@@ -152,6 +152,7 @@ buildGoPackage rec {
   };
 
   meta = with stdenv.lib; {
+    broken = true;
     description = "Starter of deepin desktop environment";
     homepage = "https://github.com/linuxdeepin/startdde";
     license = licenses.gpl3;
