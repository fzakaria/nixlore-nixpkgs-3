From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wlroots: disable -Werror
Date: Tue, 15 Dec 2026 11:22:37 +0000
Message-ID: <602730.patch.49aee0b6f2ea@nixpkgs.nixlore.dev>
In-Reply-To: <602730@nixpkgs.nixlore.dev>
References: <602730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602730/commits/49aee0b6f2ea4c0a5afe294e3da97f8108ae10b4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended by upstream.
---
 pkgs/development/libraries/wlroots/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 7d30d6bff813..394b0997716a 100644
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
