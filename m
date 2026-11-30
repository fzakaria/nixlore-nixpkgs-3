From: "Adam Dinwoodie" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wip
Date: Mon, 30 Nov 2026 16:43:32 +0000
Message-ID: <595660.patch.881456b7edb2@nixpkgs.nixlore.dev>
In-Reply-To: <595660@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660/commits/881456b7edb2121de26a14629f3839cf7b05554b
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 7676d5cc3201..0b56a510c6b1 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -322,6 +322,7 @@ make_deterministic_repo(){
     if [[ -e .git/reftable ]]; then
         echo 'cannot make a reftable-based Git repository deterministic' >&2
         echo 'consider setting `GIT_DEFAULT_REF_FORMAT=files` in your derivation environment' >&2
+        echo 'or instruct `fetchgit` or `nix-prefetch-git` not to preserve .git' >&2
         exit 65 # EX_DATAERR
     fi
 
