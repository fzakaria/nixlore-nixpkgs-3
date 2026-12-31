From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harfbuzz: revert harfbust test rebuild avoidance
Date: Thu, 31 Dec 2026 18:48:51 +0000
Message-ID: <609920.patch.6fb2348a07ac@nixpkgs.nixlore.dev>
In-Reply-To: <609920@nixpkgs.nixlore.dev>
References: <609920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609920/commits/6fb2348a07acdd198a8dca12eee35808f81d638e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

revert rebuild avoidance from 9a3c8cddbbbf572c85b563707c5cb4d27aea89db

Not-cherry-picked-because: rebuild avoidance was only for staging-next-26.11
---
 pkgs/by-name/ha/harfbuzz/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harfbuzz/package.nix b/pkgs/by-name/ha/harfbuzz/package.nix
index 67f801dc87af..cbb05831b173 100644
--- a/pkgs/by-name/ha/harfbuzz/package.nix
+++ b/pkgs/by-name/ha/harfbuzz/package.nix
@@ -51,8 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./disable-check-symbols-test.patch
     ./fix-disabled-vector-tests.patch
-  ]
-  ++ lib.optionals withCoreText [
+
     # This test relies on the assumption that CoreText is unable to handle
     # specifically crafted font offsets, tested through a font called HarfBust.
     # Handling of these in CoreText has been fixed in macOS 27.2,
