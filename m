From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symbolic-preview: fix build with rust 1.100
Date: Sat, 26 Dec 2026 04:52:45 +0000
Message-ID: <607515.patch.029cf8d097f0@nixpkgs.nixlore.dev>
In-Reply-To: <607515@nixpkgs.nixlore.dev>
References: <607515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607515/commits/029cf8d097f0b91bb57d2b7ce746256c4cd00080
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/sy/symbolic-preview/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sy/symbolic-preview/package.nix b/pkgs/by-name/sy/symbolic-preview/package.nix
index 0ba27af0ee7a..dc816b8c11ce 100644
--- a/pkgs/by-name/sy/symbolic-preview/package.nix
+++ b/pkgs/by-name/sy/symbolic-preview/package.nix
@@ -24,6 +24,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-kx+70LCQzzWAw2Xd3fKGq941540IM3Y1+r4Em4MNWbw=";
   };
 
+  # Fix build with rust ≥1.100, fixed in ashpd 0.8.2
+  postPatch = ''
+    substituteInPlace vendor/ashpd/src/desktop/clipboard.rs \
+      --replace-fail 'self.0.call("SetSelection"' 'self.0.call::<()>("SetSelection"'
+    # Let cargo accept the changed file
+    sed -i 's/"files":{[^}]*}/"files":{}/' vendor/ashpd/.cargo-checksum.json
+  '';
+
   nativeBuildInputs = [
     cargo
     desktop-file-utils
