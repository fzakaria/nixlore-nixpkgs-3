From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/ccache: adopt
Date: Wed, 25 Nov 2026 05:03:57 +0000
Message-ID: <592824.patch.599b0df8a404@nixpkgs.nixlore.dev>
In-Reply-To: <592824@nixpkgs.nixlore.dev>
References: <592824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592824/commits/599b0df8a40426df8fb56fd2a4806613726b56a4
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ccache.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/ccache.nix b/nixos/tests/ccache.nix
index 6e552effbdd1..3036ba10ce3c 100644
--- a/nixos/tests/ccache.nix
+++ b/nixos/tests/ccache.nix
@@ -1,6 +1,7 @@
 { lib, ... }:
 {
   name = "ccache";
+  meta.maintainers = with lib.maintainers; [ rhendric ];
   node.pkgsReadOnly = false;
 
   nodes.machine =
