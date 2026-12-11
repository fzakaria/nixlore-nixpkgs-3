From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] renode-unstable: set pos for nixpkgs-update
Date: Fri, 11 Dec 2026 01:45:32 +0000
Message-ID: <600583.patch.74c01375cd59@nixpkgs.nixlore.dev>
In-Reply-To: <600583@nixpkgs.nixlore.dev>
References: <600583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600583/commits/74c01375cd5941568ac1b5c0fa3f88efdfb20744
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.position pointed to renode/package.nix, so nixpkgs-update edited
the wrong file and failed to find the old version.

Taken from #589986.

Co-authored-by: znaniye <134703788+znaniye@users.noreply.github.com>
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/renode-unstable/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index c5e208c56e40..bf4825732b85 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -13,6 +13,7 @@ renode.overrideAttrs (
   finalAttrs: old: {
     pname = "renode-unstable";
     version = "1.17.1-unstable-2026-12-23";
+    pos = __curPos;
 
     src = fetchFromGitHub {
       owner = "renode";
