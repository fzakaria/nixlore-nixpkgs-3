From: "silenium-dev" <me@silenium-dev.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] talosctl: v1.14.8 -> v1.15.0
Date: Fri, 01 Jan 2027 21:08:39 +0000
Message-ID: <610295.patch.0f2ef585a504@nixpkgs.nixlore.dev>
In-Reply-To: <610295@nixpkgs.nixlore.dev>
References: <610295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610295/commits/0f2ef585a5044f053dee226ceaae93d65936628d
X-GitHub-Login: silenium-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: silenium-dev <me@silenium-dev.net>
---
 pkgs/by-name/ta/talosctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/talosctl/package.nix b/pkgs/by-name/ta/talosctl/package.nix
index bb52d2d2d0cd..b86426a74b78 100644
--- a/pkgs/by-name/ta/talosctl/package.nix
+++ b/pkgs/by-name/ta/talosctl/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "talosctl";
-  version = "1.14.8";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "siderolabs";
     repo = "talos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yqBc9gJVZm8LSK3v3yM4EBCyrZftYV3IE2NA0bgWwKo=";
+    hash = "sha256-G9HIAmOdBcVM8lU8ip0MLQK/3NeYfnRmsn5N7FyTYk8=";
   };
 
-  vendorHash = "sha256-VvsVu9l/U4J9I1zgiEq/AN1tCWL+Ak9JCXTTtO3V+Po=";
+  vendorHash = "sha256-B/6ELxuxdogpn6hlQEjmUIRKToH08QDXV+X3dLGY1wY=";
 
   postPatch = lib.optionalString withQemu ''
     substituteInPlace pkg/provision/providers/qemu/arch.go \
