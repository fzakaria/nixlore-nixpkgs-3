From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/misc/nemu/default.nix
Date: Sat, 07 Mar 2020 18:41:59 +0000
Message-ID: <82004.patch.1a082ef2bb99@nixpkgs.nixlore.dev>
In-Reply-To: <82004@nixpkgs.nixlore.dev>
References: <82004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82004/commits/1a082ef2bb999f4e89617ac9549f6821aeeb5b64
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just leave me alone with this bikeshedding for gods sake.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/nemu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/nemu/default.nix b/pkgs/applications/misc/nemu/default.nix
index 0347f4690ed9..da6c6a5d794e 100644
--- a/pkgs/applications/misc/nemu/default.nix
+++ b/pkgs/applications/misc/nemu/default.nix
@@ -51,8 +51,8 @@ stdenv.mkDerivation rec {
     ncurses
     qemu
     sqlite
-  ] ++ (lib.optional withNetworkMap graphviz)
-    ++ (lib.optional withDbus dbus);
+  ] ++ lib.optional withNetworkMap graphviz
+    ++ lib.optional withDbus dbus;
 
   cmakeFlags = lib.optional debugBuild "-DNM_DEBUG=ON"
     ++ lib.optional ovfSupport "-DNM_WITH_OVF_SUPPORT=ON"
