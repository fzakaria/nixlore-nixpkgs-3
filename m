From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] mkLibretroCore: disable the retroarch launcher on darwin
Date: Mon, 28 Dec 2026 00:55:20 +0000
Message-ID: <608285.patch.a731a79fdee1@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/a731a79fdee1e485525f1c618c15cc7f4e4e99c8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/mkLibretroCore.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix b/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
index 32e86ae98316..f03f88017445 100644
--- a/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
+++ b/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
@@ -38,7 +38,8 @@ lib.extendMkDerivation {
       ## Setting `normalizeCore` to `true` will convert `-` to `_` on the core filename
       normalizeCore ? true,
       ## Whether to include a wrapper script which launches this core with RetroArch
-      includeRetroArch ? true,
+      ## Off on darwin, where retroarch-bare is broken
+      includeRetroArch ? !stdenv.hostPlatform.isDarwin,
       ...
     }:
     let
