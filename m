From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbox: Add `changelog` field to `meta` attrrset
Date: Mon, 21 Dec 2026 19:34:19 +0000
Message-ID: <605666.patch.b34ea1f33d71@nixpkgs.nixlore.dev>
In-Reply-To: <605666@nixpkgs.nixlore.dev>
References: <605666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605666/commits/b34ea1f33d71315614678d4ec00c1c608771fd10
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This[0] MR was made, and later tweaked, so future releases of Buildbox
will have a changelog on the release page.

[0]: https://gitlab.com/BuildGrid/buildbox/buildbox/-/merge_requests/1262

(cherry picked from commit 2bbe8b5df3863e67717ff840f5cc5b1e16505fd5)
---
 pkgs/by-name/bu/buildbox/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
index 47ae394c6513..16c54cddd7d8 100644
--- a/pkgs/by-name/bu/buildbox/package.nix
+++ b/pkgs/by-name/bu/buildbox/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    changelog = "https://gitlab.com/BuildGrid/buildbox/buildbox/-/releases/${finalAttrs.src.tag}";
     description = "Set of tools for remote worker build execution";
     homepage = "https://gitlab.com/BuildGrid/buildbox/";
     license = lib.licenses.asl20;
