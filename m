From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/92] neovim-unwrapped: apply CVE-2026-152809.patch
Date: Fri, 18 Dec 2026 20:43:36 +0000
Message-ID: <604396.patch.b2742d75a054@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/b2742d75a0546e03ea9f86802c37400c4dea8c53
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: neovim-unwrapped on master is on 0.13
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 05977ae5accb..dc457a64c8b4 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   gettext,
   libuv,
@@ -121,6 +122,12 @@ stdenv.mkDerivation (
       # necessary so that nix can handle `UpdateRemotePlugins` for the plugins
       # it installs. See https://github.com/neovim/neovim/issues/9413.
       ./system_rplugin_manifest.patch
+
+      # CVE-2026-152809
+      (fetchpatch {
+        url = "https://github.com/neovim/neovim/commit/ec234193ef0bec3f17ee133a8bf8f32eaa5ff39b.patch";
+        hash = "sha256-w6HeJt0jqjpbXaziX/Wjoy+6UyvS+16WZn++8CYTjPo=";
+      })
     ];
 
     inherit lua;
