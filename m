From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trilium-desktop: 0.107.0 -> 0.108.0
Date: Tue, 15 Dec 2026 21:32:24 +0000
Message-ID: <602964.patch.46ac27488047@nixpkgs.nixlore.dev>
In-Reply-To: <602964@nixpkgs.nixlore.dev>
References: <602964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602964/commits/46ac27488047187a124712ad9497423f3bf38c7b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit df52064fed3bf61e2ba44e64b58898fbddfdce38)
---
 pkgs/by-name/tr/trilium-desktop/package.nix | 8 ++++----
 pkgs/by-name/tr/trilium-server/package.nix  | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/tr/trilium-desktop/package.nix b/pkgs/by-name/tr/trilium-desktop/package.nix
index c5ed8c7eab19..5a86562b5466 100644
--- a/pkgs/by-name/tr/trilium-desktop/package.nix
+++ b/pkgs/by-name/tr/trilium-desktop/package.nix
@@ -15,7 +15,7 @@
 
 let
   pname = "trilium-desktop";
-  version = "0.107.0";
+  version = "0.108.0";
 
   triliumSource = os: arch: hash: {
     url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-v${version}-${os}-${arch}.zip";
@@ -26,9 +26,9 @@ let
   darwinSource = triliumSource "macos";
 
   # exposed like this for update.sh
-  x86_64-linux.hash = "sha256-pv6WquROAy8YJFLC7zmm/VZGIVO/FRvQu6ezvgaTebo=";
-  aarch64-linux.hash = "sha256-p5naczop+OoL9u/vGrnJ/Io47s0R1XgKMLPuWDllow8=";
-  aarch64-darwin.hash = "sha256-I5xRMcKSJWvePRd665/V4Ypcn30Q1ffbZ435jH8zjs0=";
+  x86_64-linux.hash = "sha256-fE53HAdfrZotDWxqJ3AC5UnWs9HFQ+ibnJSUp7ebTGE=";
+  aarch64-linux.hash = "sha256-e+8Ow4nL86FGHAY//UoqniMsgwqXTPtUJC3mrpDzVp0=";
+  aarch64-darwin.hash = "sha256-aR3CPetPleT/YbEevgh9vrAYSvTcwcK0DabQVdSea1M=";
 
   sources = {
     x86_64-linux = linuxSource "x64" x86_64-linux.hash;
diff --git a/pkgs/by-name/tr/trilium-server/package.nix b/pkgs/by-name/tr/trilium-server/package.nix
index 9107bfc428d2..ee37a270a42b 100644
--- a/pkgs/by-name/tr/trilium-server/package.nix
+++ b/pkgs/by-name/tr/trilium-server/package.nix
@@ -8,12 +8,12 @@
 }:
 
 let
-  version = "0.107.0";
+  version = "0.108.0";
 
   serverSource_x64.url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-Server-v${version}-linux-x64.tar.xz";
-  serverSource_x64.hash = "sha256-ohe1rHAuS9nUAc/VxunuJfCm9KDGc0XGW9Z9yGY9Pc4=";
+  serverSource_x64.hash = "sha256-5hR1KIMkaRNFKgOqX+glurxur8QZY1K+zE/dNxhffzk=";
   serverSource_arm64.url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-Server-v${version}-linux-arm64.tar.xz";
-  serverSource_arm64.hash = "sha256-XdWgbTUPT4cuvsC3Fw6u9ImVX3a6YtmekyVpeMyQIoE=";
+  serverSource_arm64.hash = "sha256-JLwJhVE6Dz8b7KwZtnPyCq/NnpsLEP8WpZO9Zo61ANA=";
 
   serverSource =
     if stdenv.hostPlatform.isx86_64 then
