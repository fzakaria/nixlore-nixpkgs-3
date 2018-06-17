From: "Tim Cuthbertson" <tim@gfxmonk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-git: fix output `fetchSubmodules` property
Date: Sun, 17 Jun 2018 11:39:39 +0000
Message-ID: <42129.patch.c5454933a1be@nixpkgs.nixlore.dev>
In-Reply-To: <42129@nixpkgs.nixlore.dev>
References: <42129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42129/commits/c5454933a1be9fc42baf0646e216826522d38275
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/nix-prefetch-git | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 1d993dcc1094..3cf4ecc280fe 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -356,7 +356,7 @@ print_results() {
   "rev": "$(json_escape "$fullRev")",
   "date": "$(json_escape "$commitDateStrict8601")",
   "$(json_escape "$hashType")": "$(json_escape "$hash")",
-  "fetchSubmodules": $([[ -n "fetchSubmodules" ]] && echo true || echo false)
+  "fetchSubmodules": $([[ -n "$fetchSubmodules" ]] && echo true || echo false)
 }
 EOF
     fi
