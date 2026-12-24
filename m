From: "felix" <in@0x23.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtr: fix build on darwin
Date: Thu, 24 Dec 2026 13:00:45 +0000
Message-ID: <606908.patch.901be3a08b77@nixpkgs.nixlore.dev>
In-Reply-To: <606908@nixpkgs.nixlore.dev>
References: <606908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606908/commits/901be3a08b77093a6448b63a37532f128f48c55a
X-GitHub-Login: soupdiver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/mt/mtr/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/mt/mtr/package.nix b/pkgs/by-name/mt/mtr/package.nix
index 6e09ea2082a0..33986186e84a 100644
--- a/pkgs/by-name/mt/mtr/package.nix
+++ b/pkgs/by-name/mt/mtr/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   autoreconfHook,
   pkg-config,
   libcap,
@@ -22,6 +23,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-WTrghvHOaysXzJxqllhq/G9+rIsVIXznwtP0UodXQiw=";
   };
 
+  patches = [
+    # Declare addwstr() where _GNU_SOURCE does not imply _XOPEN_SOURCE (Darwin, musl).
+    # Remove after the next update.
+    (fetchpatch {
+      url = "https://github.com/traviscross/mtr/commit/81fded1cf449af7f53ea537904dc13c520df8bd4.patch?full_index=1";
+      hash = "sha256-x6bQ/lE2bvLU+QLweJKiuABI+/FOoQa7MIQ6dtyu4c0=";
+    })
+  ];
+
   # we need this before autoreconfHook does its thing
   postPatch = ''
     echo ${version} > .tarball-version
