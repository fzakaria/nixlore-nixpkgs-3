From: "DarkGuibrine" <me@darkgui.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] keyguard: 4.0.0 -> 4.1.0
Date: Fri, 18 Dec 2026 01:56:25 +0000
Message-ID: <604029.patch.2ab77070d64e@nixpkgs.nixlore.dev>
In-Reply-To: <604029@nixpkgs.nixlore.dev>
References: <604029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604029/commits/2ab77070d64e284013f2964fa0bb36da179f1669
X-GitHub-Login: DarkGuibrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AChep/keyguard-app/releases/tag/r20261231
Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
---
 pkgs/by-name/ke/keyguard/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 5331f5c06c2e..2592fe2d92c1 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -29,18 +29,18 @@
 let
   gradle = gradle_9;
 
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "AChep";
     repo = "keyguard-app";
-    tag = "r20261228";
-    hash = "sha256-NyevNsKXmsMVxitIqkrhdpix98O5JlQVu6ernU0i5/s=";
+    tag = "r20261231";
+    hash = "sha256-Bj+Vk1yMyMNF0uiyGUdwDRMSA2v/3WI+rFKvUlWfjF4=";
   };
 
   # the helpers are built by gradle, so their crates are vendored
   # (util/crypto has its own lockfile). update.sh refreshes these hashes.
-  rootCargoHash = "sha256-bdQghTJBqSGxcRzQZ6AvpXbCeHfYMOKXWVgbjB2sRD0=";
+  rootCargoHash = "sha256-DT4T8T7C/iP3RMdoLhNIeSMlBZaP30iZuk0cqkWRT4E=";
   cryptoCargoHash = "sha256-sYdjUx0bwUvyzO5wajKx8LgaxlwoJVauXh1XMP8kiNU=";
 
   rootCargoVendor = rustPlatform.fetchCargoVendor {
