From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linux-libre: add myself as a maintainer
Date: Mon, 20 Aug 2018 22:49:17 +0000
Message-ID: <45411.patch.a202c25ff792@nixpkgs.nixlore.dev>
In-Reply-To: <45411@nixpkgs.nixlore.dev>
References: <45411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45411/commits/a202c25ff792077abf76e31e7a5b192ee9ae4a26
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-libre.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/linux-libre.nix b/pkgs/os-specific/linux/kernel/linux-libre.nix
index 6c9fa6a4c7ad..10f8cdd6c24b 100644
--- a/pkgs/os-specific/linux/kernel/linux-libre.nix
+++ b/pkgs/os-specific/linux/kernel/linux-libre.nix
@@ -16,6 +16,7 @@ let
 in linux.override {
   argsOverride = {
     modDirVersion = "${linux.modDirVersion}-gnu";
+
     src = stdenv.mkDerivation {
       name = "${linux.name}-libre-src";
       src = linux.src;
@@ -30,5 +31,7 @@ in linux.override {
         cp -r . "$out"
       '';
     };
+
+    maintainers = [ lib.maintainers.qyliss ];
   };
 }
