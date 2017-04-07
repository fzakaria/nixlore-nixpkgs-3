From: "Sean Haugh" <sean.haugh@vertivco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3: add separateDebugInfo
Date: Fri, 07 Apr 2017 20:28:58 +0000
Message-ID: <24725.patch.30b6561982bc@nixpkgs.nixlore.dev>
In-Reply-To: <24725@nixpkgs.nixlore.dev>
References: <24725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24725/commits/30b6561982bc086a74261a8efe0ccddd178ba13a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
index b6de07bff8ad..fded295b0ef1 100644
--- a/pkgs/applications/window-managers/i3/default.nix
+++ b/pkgs/applications/window-managers/i3/default.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  separateDebugInfo = true;
+
   meta = with stdenv.lib; {
     description = "A tiling window manager";
     homepage    = "http://i3wm.org";
