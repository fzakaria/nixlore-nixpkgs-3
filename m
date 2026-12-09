From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rocmPackages.mscclpp: deprecate
Date: Wed, 09 Dec 2026 22:43:24 +0000
Message-ID: <600067.patch.cca3934dcbbe@nixpkgs.nixlore.dev>
In-Reply-To: <600067@nixpkgs.nixlore.dev>
References: <600067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600067/commits/cca3934dcbbef092953d01d79dba7946649d5dce
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/7/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/7/default.nix b/pkgs/development/rocm-modules/7/default.nix
index 6ef44a108b01..e8c3f4ecf4f3 100644
--- a/pkgs/development/rocm-modules/7/default.nix
+++ b/pkgs/development/rocm-modules/7/default.nix
@@ -113,8 +113,6 @@ let
 
       rocfft = self.callPackage ./rocfft { };
 
-      mscclpp = self.callPackage ./mscclpp { };
-
       rccl = self.callPackage ./rccl { };
 
       rocshmem = self.callPackage ./rocshmem { };
@@ -250,6 +248,10 @@ let
       };
     }
     // lib.optionalAttrs config.allowAliases {
+      mscclpp = lib.warnOnInstantiate ''
+        'rocmPackages.mscclpp' is deprecated and will be removed, rccl now builds its own vendored MSCCL++
+      '' (self.callPackage ./mscclpp { }); # Added 2026-12-11
+
       rpp-opencl = throw ''
         'rpp-opencl' has been removed as it has been broken for a year and has no consuming packages.
         Use 'rpp' or 'rpp-cpu' instead.
