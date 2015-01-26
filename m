From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixui: update to 0.1.1
Date: Mon, 26 Jan 2015 09:23:33 +0000
Message-ID: <5983.patch.f550c76d0e54@nixpkgs.nixlore.dev>
In-Reply-To: <5983@nixpkgs.nixlore.dev>
References: <5983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5983/commits/f550c76d0e54ab61066a7e6fd0220c3c4e3df296
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nixui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nixui/default.nix b/pkgs/tools/package-management/nixui/default.nix
index 1296a9be3236..713bc361623e 100644
--- a/pkgs/tools/package-management/nixui/default.nix
+++ b/pkgs/tools/package-management/nixui/default.nix
@@ -4,11 +4,11 @@
 , configurations ? (config.nixui.configurations or ["/etc/nixos/configuration.nix"])
 , NIX_PATH ? (config.nixui.NIX_PATH or "/nix/var/nix/profiles/per-user/root/channels/nixos:nixpkgs=/etc/nixos/nixpkgs:nixos-config=/etc/nixos/configuration.nix") }:
 let
-  version = "0.1.0";
+  version = "0.1.1";
   src = fetchgit {
     url = "git://github.com/matejc/nixui.git";
     rev = "refs/tags/${version}";
-    sha256 = "198inv8ih751fc1l4dvjp9p6k4kfacikab61v6f604d45psnk6qf";
+    sha256 = "03m4p62aya8zvdrqhjcsqgf5yj8rvnjf4vx72ck5rci1gnzxk4r3";
   };
   nixui = (import ./node-default.nix { nixui = src; inherit pkgs; }).build;
   script = writeScript "nixui" ''
