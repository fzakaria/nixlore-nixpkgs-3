From: "SteveWinst10" <75876356+SteveWinst10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cisco-packet-tracer_9: keep 9.0.1 alongside 9.2.0
Date: Wed, 23 Dec 2026 15:32:28 +0000
Message-ID: <606515.patch.dfcdaafd0098@nixpkgs.nixlore.dev>
In-Reply-To: <606515@nixpkgs.nixlore.dev>
References: <606515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606515/commits/dfcdaafd0098a0af00fc442d6e460d2ffd32a90b
X-GitHub-Login: SteveWinst10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep 9.0.1 so users who don't want to download the 9.2.0 .deb can
override the version attribute.

Co-authored-by: Gergő Gutyina <gutyina.gergo.2@gmail.com>
---
 pkgs/by-name/ci/cisco-packet-tracer_9/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix b/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
index 5713588877b5..69e2b27c0694 100644
--- a/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
+++ b/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
@@ -20,6 +20,10 @@ appimageTools.wrapType2 (finalAttrs: {
     src =
       let
         sources = {
+          "9.0.1" = {
+            name = "CiscoPacketTracer_901_Ubuntu_64bit.deb";
+            hash = "sha256-NoPdh+d5iFNyrpo1wabllNEvST5knnxpdAhynBRZR5s=";
+          };
           "9.2.0" = {
             name = "CiscoPacketTracer_920_Ubuntu_64bit.deb";
             hash = "sha256-vAr2GLLZC164n7FGFi70WE8IvsdP1j7V6nCouh+dkB0=";
