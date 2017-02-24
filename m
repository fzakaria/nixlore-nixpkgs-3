From: "Jonathan Rudenberg" <jonathan@titanous.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kodi: Explicitly compile in libcec support
Date: Fri, 24 Feb 2017 23:30:32 +0000
Message-ID: <23159.patch.42fb02bb9a51@nixpkgs.nixlore.dev>
In-Reply-To: <23159@nixpkgs.nixlore.dev>
References: <23159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23159/commits/42fb02bb9a51450b6f83a40a7db79f3c3fce9b2c
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this flag prevents silent breakage of CEC support.
---
 pkgs/applications/video/kodi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
index ee0be6419aa0..d7625b8ebacc 100644
--- a/pkgs/applications/video/kodi/default.nix
+++ b/pkgs/applications/video/kodi/default.nix
@@ -100,7 +100,7 @@ in stdenv.mkDerivation rec {
       ./bootstrap
     '';
 
-    configureFlags = [ ]
+    configureFlags = [ "--enable-libcec" ]
     ++ lib.optional (!sambaSupport) "--disable-samba"
     ++ lib.optional vdpauSupport "--enable-vdpau"
     ++ lib.optional pulseSupport "--enable-pulse"
