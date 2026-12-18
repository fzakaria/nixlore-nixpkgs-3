From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tzpfms: add package to stage-2 service PATH
Date: Fri, 18 Dec 2026 18:22:52 +0000
Message-ID: <604340.patch.e688cf41b5c2@nixpkgs.nixlore.dev>
In-Reply-To: <604340@nixpkgs.nixlore.dev>
References: <604340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604340/commits/e688cf41b5c2b136ec0abe2b25d3c7f08524a72e
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generated tzpfms-load-* services call zfs-tmp-* programs by name, &
while added to initrd units, stage-2 wasn’t
---
 nixos/modules/system/boot/tzpfms.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/tzpfms.nix b/nixos/modules/system/boot/tzpfms.nix
index bd40fb9e2cf4..63ea52b57283 100644
--- a/nixos/modules/system/boot/tzpfms.nix
+++ b/nixos/modules/system/boot/tzpfms.nix
@@ -83,6 +83,7 @@ let
       pool,
       mountUnits,
       script,
+      path ? [ ],
     }:
     {
       description = "Load TPM keys for ZFS pool “${pool}”";
@@ -94,7 +95,7 @@ let
         Type = "oneshot";
         RemainAfterExit = true;
       };
-      inherit script;
+      inherit script path;
     };
 
   backendArgs = lib.escapeShellArgs (
@@ -232,6 +233,7 @@ in
           inherit pool;
           mountUnits = mnts;
           script = mkTzpfmsScript (datasetsByPool.${pool} or [ ]);
+          path = [ cfg.package ];
         };
       }
     );
