From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixui: update to 0.1.2
Date: Tue, 27 Jan 2015 17:04:00 +0000
Message-ID: <6005.patch.dec220559d1f@nixpkgs.nixlore.dev>
In-Reply-To: <6005@nixpkgs.nixlore.dev>
References: <6005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6005/commits/dec220559d1f0a035ee979019159d3b216070756
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nixui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nixui/default.nix b/pkgs/tools/package-management/nixui/default.nix
index 713bc361623e..73004091a425 100644
--- a/pkgs/tools/package-management/nixui/default.nix
+++ b/pkgs/tools/package-management/nixui/default.nix
@@ -4,11 +4,11 @@
 , configurations ? (config.nixui.configurations or ["/etc/nixos/configuration.nix"])
 , NIX_PATH ? (config.nixui.NIX_PATH or "/nix/var/nix/profiles/per-user/root/channels/nixos:nixpkgs=/etc/nixos/nixpkgs:nixos-config=/etc/nixos/configuration.nix") }:
 let
-  version = "0.1.1";
+  version = "0.1.2";
   src = fetchgit {
     url = "git://github.com/matejc/nixui.git";
     rev = "refs/tags/${version}";
-    sha256 = "03m4p62aya8zvdrqhjcsqgf5yj8rvnjf4vx72ck5rci1gnzxk4r3";
+    sha256 = "0rq8q867j4fx5j8mkidbwgbzqj4w4xi45xr8ya79m6v3iqqblhhj";
   };
   nixui = (import ./node-default.nix { nixui = src; inherit pkgs; }).build;
   script = writeScript "nixui" ''
