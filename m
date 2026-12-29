From: "Katherine Pata" <me@kitty.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niri: fix TZDIR in unit environment
Date: Tue, 29 Dec 2026 04:59:38 +0000
Message-ID: <608807.patch.0aa0cb973d4b@nixpkgs.nixlore.dev>
In-Reply-To: <608807@nixpkgs.nixlore.dev>
References: <608807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608807/commits/0aa0cb973d4bae9786331ea5d364d8c064f78d04
X-GitHub-Login: kittydoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/niri.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
index 67869517d706..62bd717485d7 100644
--- a/nixos/modules/programs/wayland/niri.nix
+++ b/nixos/modules/programs/wayland/niri.nix
@@ -57,6 +57,10 @@ in
           # clobbering the PATH that niri-session imported into the user
           # manager and breaking spawn actions that rely on it.
           enableDefaultPath = false;
+          # Similarly, keep /etc/zoneinfo from niri-session, rather than
+          # overwriting it with the store path, breaking child processes
+          # that rely on the /etc/localtime symlink.
+          environment.TZDIR = null;
         };
 
         xdg.portal = {
