From: "Graham Christensen" <graham.christensen@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] Final fixup: everything seems to run with -eux
Date: Thu, 21 Sep 2017 06:10:29 +0000
Message-ID: <29628.patch.71d16927e269@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628/commits/71d16927e26944aadff71a3f6c7461e14879144f
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/linuxkit-builder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/linuxkit-builder/default.nix b/pkgs/build-support/vm/linuxkit-builder/default.nix
index 280ab7fda58c..d2d6369e7214 100644
--- a/pkgs/build-support/vm/linuxkit-builder/default.nix
+++ b/pkgs/build-support/vm/linuxkit-builder/default.nix
@@ -215,7 +215,7 @@ stage2Init = let
 
     mkdir -p /etc/acpi/PWRF /etc/acpi/events
     cat ${script_poweroff} > /etc/acpi/PWRF/00000080
-    chmod +x "$pkgdir"/etc/acpi/PWRF/00000080
+    chmod +x /etc/acpi/PWRF/00000080
 
     # ${pkgsLinux.acpid}/bin/acpid -d
 
