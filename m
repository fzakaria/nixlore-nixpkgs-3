From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] guestfs-tools: add qemu to PATH of virt-builder and virt-sparsify
Date: Wed, 16 Dec 2026 13:35:40 +0000
Message-ID: <603203.patch.20375bedda9e@nixpkgs.nixlore.dev>
In-Reply-To: <603203@nixpkgs.nixlore.dev>
References: <603203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603203/commits/20375bedda9e8bcb29256d6c3bf88b114b8a01dc
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gu/guestfs-tools/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gu/guestfs-tools/package.nix b/pkgs/by-name/gu/guestfs-tools/package.nix
index da9bd3f516a8..6f4ffd401b7a 100644
--- a/pkgs/by-name/gu/guestfs-tools/package.nix
+++ b/pkgs/by-name/gu/guestfs-tools/package.nix
@@ -105,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath [
           curl
           gnupg
+          qemu
         ]
       }:$out/bin \
       --suffix VIRT_BUILDER_DIRS : /etc:$out/etc
@@ -117,6 +118,9 @@ stdenv.mkDerivation (finalAttrs: {
           libguestfs-with-appliance
         ]
       }
+
+    wrapProgram $out/bin/virt-sparsify \
+      --prefix PATH : ${lib.makeBinPath [ qemu ]}
   '';
 
   passthru.updateScript = gitUpdater {
