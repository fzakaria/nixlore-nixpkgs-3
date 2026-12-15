From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wlroots: disable -Werror
Date: Tue, 15 Dec 2026 11:22:37 +0000
Message-ID: <602730.patch.95ebfc8c992b@nixpkgs.nixlore.dev>
In-Reply-To: <602730@nixpkgs.nixlore.dev>
References: <602730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602730/commits/95ebfc8c992b8e4e7a1b9cc4f5e64bb110a2ffde
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended by upstream.
---
 pkgs/development/libraries/wlroots/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 2b21fecc755f..6d36a3f1243f 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -109,6 +109,8 @@ let
 
       mesonFlags = [
         (lib.mesonEnable "xwayland" finalAttrs.enableXWayland)
+        # https://gitlab.freedesktop.org/wlroots/wlroots/-/wikis/Packaging-recommendations
+        (lib.mesonBool "werror" false)
       ]
       # The other allocator, udmabuf, is a linux-specific API
       ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
