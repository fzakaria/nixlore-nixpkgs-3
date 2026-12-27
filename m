From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] libretro.eightyone: fix build on darwin
Date: Sun, 27 Dec 2026 23:44:43 +0000
Message-ID: <608274.patch.e05d3d87a8f8@nixpkgs.nixlore.dev>
In-Reply-To: <608274@nixpkgs.nixlore.dev>
References: <608274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608274/commits/e05d3d87a8f8a8d19ab5d390d9ebfc604fe0f751
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/eightyone.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/eightyone.nix b/pkgs/by-name/li/libretroPackages/cores/eightyone.nix
index c7ba96f08379..b615fb5dedbc 100644
--- a/pkgs/by-name/li/libretroPackages/cores/eightyone.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/eightyone.nix
@@ -14,6 +14,9 @@ mkLibretroCore {
     hash = "sha256-/5SC7RVYZeG3iwdHn58LabtY5pHMMWOAD8Nuw5Deo7s=";
   };
 
+  # The register keyword was removed in C++17
+  env.NIX_CFLAGS_COMPILE = "-Wno-register";
+
   meta = {
     description = "Port of EightyOne to libretro";
     homepage = "https://github.com/libretro/81-libretro";
