From: "Charles Strahan" <charles@cstrahan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoom-us: don't add mesa to the LD_LIBRARY_PATH
Date: Tue, 27 Jun 2017 22:26:14 +0000
Message-ID: <26916.patch.7df1e0e0bf6f@nixpkgs.nixlore.dev>
In-Reply-To: <26916@nixpkgs.nixlore.dev>
References: <26916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26916/commits/7df1e0e0bf6f8e0221ddc7440d95b498e70eece9
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zoom-us was failing to launch under the proprietary nvidia drivers,
as described in the comments of #26596.

Closes #26916
---
 .../networking/instant-messengers/zoom-us/default.nix            | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 45fb10da391e..d77cf347e5a8 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -29,7 +29,6 @@ in stdenv.mkDerivation {
     libpulseaudio
     libxml2
     libxslt
-    mesa
     nspr
     nss
     sqlite
