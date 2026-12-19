From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trilium-desktop: 0.108.0 -> 0.108.1
Date: Sat, 19 Dec 2026 19:53:09 +0000
Message-ID: <604773.patch.63897738bd05@nixpkgs.nixlore.dev>
In-Reply-To: <604773@nixpkgs.nixlore.dev>
References: <604773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604773/commits/63897738bd0573245a8bbff29f4529043aa75505
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 234a9d0b6dcc7d8067f87f3179b65b5b7f978ef3)
---
 pkgs/by-name/tr/trilium-desktop/package.nix | 8 ++++----
 pkgs/by-name/tr/trilium-server/package.nix  | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/tr/trilium-desktop/package.nix b/pkgs/by-name/tr/trilium-desktop/package.nix
index 5a86562b5466..4a32872d23f6 100644
--- a/pkgs/by-name/tr/trilium-desktop/package.nix
+++ b/pkgs/by-name/tr/trilium-desktop/package.nix
@@ -15,7 +15,7 @@
 
 let
   pname = "trilium-desktop";
-  version = "0.108.0";
+  version = "0.108.1";
 
   triliumSource = os: arch: hash: {
     url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-v${version}-${os}-${arch}.zip";
@@ -26,9 +26,9 @@ let
   darwinSource = triliumSource "macos";
 
   # exposed like this for update.sh
-  x86_64-linux.hash = "sha256-fE53HAdfrZotDWxqJ3AC5UnWs9HFQ+ibnJSUp7ebTGE=";
-  aarch64-linux.hash = "sha256-e+8Ow4nL86FGHAY//UoqniMsgwqXTPtUJC3mrpDzVp0=";
-  aarch64-darwin.hash = "sha256-aR3CPetPleT/YbEevgh9vrAYSvTcwcK0DabQVdSea1M=";
+  x86_64-linux.hash = "sha256-7NUivPNsssD3cs7spHy5OxHd2u9e4B6V8I9w2xuaOqc=";
+  aarch64-linux.hash = "sha256-UilsMIP56vrZs8zcEXnTo0XDBjdlUh9t1RALEw4qNtI=";
+  aarch64-darwin.hash = "sha256-mOzQhM2zFjc1Epg9oORVF00P0QbWmy1bpvHtfWtzRZ4=";
 
   sources = {
     x86_64-linux = linuxSource "x64" x86_64-linux.hash;
diff --git a/pkgs/by-name/tr/trilium-server/package.nix b/pkgs/by-name/tr/trilium-server/package.nix
index ee37a270a42b..2a7750ef7e14 100644
--- a/pkgs/by-name/tr/trilium-server/package.nix
+++ b/pkgs/by-name/tr/trilium-server/package.nix
@@ -8,12 +8,12 @@
 }:
 
 let
-  version = "0.108.0";
+  version = "0.108.1";
 
   serverSource_x64.url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-Server-v${version}-linux-x64.tar.xz";
-  serverSource_x64.hash = "sha256-5hR1KIMkaRNFKgOqX+glurxur8QZY1K+zE/dNxhffzk=";
+  serverSource_x64.hash = "sha256-J23GCw+tWjwrBt5WfHD2BMEmGR8BSCMogNkcYfw+Ac0=";
   serverSource_arm64.url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-Server-v${version}-linux-arm64.tar.xz";
-  serverSource_arm64.hash = "sha256-JLwJhVE6Dz8b7KwZtnPyCq/NnpsLEP8WpZO9Zo61ANA=";
+  serverSource_arm64.hash = "sha256-0oIy0rvCLl5N+MZLek5hAFEg2DioJWVnYVnwmUDDDjg=";
 
   serverSource =
     if stdenv.hostPlatform.isx86_64 then
