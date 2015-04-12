From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/24] webkitgtk: Don't cross-build with geoclue2.
Date: Sun, 12 Apr 2015 06:45:15 +0000
Message-ID: <7334.patch.7d0c5bbe08e9@nixpkgs.nixlore.dev>
In-Reply-To: <7334@nixpkgs.nixlore.dev>
References: <7334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7334/commits/7d0c5bbe08e9f2f600d55228c7f38fd4a614ebdf
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The geoclue2 service is a D-Bus service, so it's relevant only for
native builds, particularily for (GNU/)Linux. I haven't checked whether
we do any checks for Darwin and do conditional compilation with or
without enableGeoLocation, but in any case it's not relevant, because it
would have failed nevertheless even before this change.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/webkitgtk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index f67e3f2468b4..8582e1edf4e0 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     gtk2 wayland libwebp enchant
     libxml2 libsecret libxslt harfbuzz libpthreadstubs
     gst-plugins-base
-  ] ++ optional enableGeoLocation geoclue2;
+  ] ++ optional (enableGeoLocation && !(stdenv ? cross)) geoclue2;
 
   propagatedBuildInputs = [
     libsoup gtk3
