From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] talosctl: 1.14.8 -> 1.14.9
Date: Tue, 22 Dec 2026 13:05:12 +0000
Message-ID: <605979.patch.d2ca1a93d245@nixpkgs.nixlore.dev>
In-Reply-To: <605979@nixpkgs.nixlore.dev>
References: <605979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605979/commits/d2ca1a93d2453dd95e95fb5be482607795665a7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/talosctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/talosctl/package.nix b/pkgs/by-name/ta/talosctl/package.nix
index bb52d2d2d0cd..d79e84bcb1d5 100644
--- a/pkgs/by-name/ta/talosctl/package.nix
+++ b/pkgs/by-name/ta/talosctl/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "talosctl";
-  version = "1.14.8";
+  version = "1.14.9";
 
   src = fetchFromGitHub {
     owner = "siderolabs";
     repo = "talos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yqBc9gJVZm8LSK3v3yM4EBCyrZftYV3IE2NA0bgWwKo=";
+    hash = "sha256-kAjZZlEyG9NzYDI3xLJ/lB8ttzClnaxNKwBWniVjZPo=";
   };
 
-  vendorHash = "sha256-VvsVu9l/U4J9I1zgiEq/AN1tCWL+Ak9JCXTTtO3V+Po=";
+  vendorHash = "sha256-vrE/On6f7ybc/SPV+XSo/gM/nF92z73aubRoYoTIFEs=";
 
   postPatch = lib.optionalString withQemu ''
     substituteInPlace pkg/provision/providers/qemu/arch.go \
