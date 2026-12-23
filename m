From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen: fetch src tarball instead of git in update script
Date: Wed, 23 Dec 2026 20:43:43 +0000
Message-ID: <606630.patch.990ad45b9c59@nixpkgs.nixlore.dev>
In-Reply-To: <606630@nixpkgs.nixlore.dev>
References: <606630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606630/commits/990ad45b9c5971c57a98969e69851d59dbd7e034
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script uses `nix-prefetch-git`, which saves the source FOD
under `/nix/store/<hash>-zen-kernel`, which is derived from the url [1^].

However, the derivation itself uses `fetchFromGitHub`, which expects the
FOD name to be `/nix/store/<hash>-source` [2^]. This discrepancy causes
the FOD to be needlessly re-fetched when building the package after an
update, and in some cases rate-limits by GitHub.

Instead, we can simply fetch the tarball using `nix-prefetch-url`, which
keeps the FOD name consistent, and removes our dependancy on
`nix-prefetch-git`.

[1^]: https://github.com/NixOS/nixpkgs/blob/8b51408ff6cd5d69a554b950f52aekj0b2408f2ce0/pkgs/build-support/fetchgit/nix-prefetch-git#L532-L536
[2^]: https://github.com/NixOS/nixpkgs/blob/5eef76b781f0da9efb2f04b2797c5a0f940a4316/pkgs/top-level/config.nix#L97
---
 pkgs/os-specific/linux/kernel/update-zen.py | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/update-zen.py b/pkgs/os-specific/linux/kernel/update-zen.py
index cf33df902057..5ff2d4131d68 100755
--- a/pkgs/os-specific/linux/kernel/update-zen.py
+++ b/pkgs/os-specific/linux/kernel/update-zen.py
@@ -1,5 +1,5 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix nix-prefetch-git
+#! nix-shell -i python3 -p python3 nix
 
 import fileinput
 import json
@@ -37,17 +37,6 @@ def get_commit_date(repo, sha):
         return 'unstable-' + date
 
 
-def nix_prefetch_git(url, rev):
-    """Prefetches the requested Git revision (incl. submodules) of the given repository URL."""
-    print(f'nix-prefetch-git {url} {rev}')
-    out = subprocess.check_output([
-        'nix-prefetch-git', '--quiet',
-        '--url', url,
-        '--rev', rev,
-        '--fetch-submodules'])
-    return json.loads(out)['sha256']
-
-
 def nix_prefetch_url(url, unpack=False):
     """Prefetches the content of the given URL."""
     print(f'nix-prefetch-url {url}')
@@ -113,5 +102,8 @@ if __name__ == "__main__":
             break
     old_version, old_suffix = read_file('zen-kernels.nix')
     if old_version != zen_version or old_suffix != zen_suffix:
-        zen_hash = nix_prefetch_git('https://github.com/zen-kernel/zen-kernel.git', zen_tag)
+        zen_hash = nix_prefetch_url(
+            f"https://github.com/zen-kernel/zen-kernel/archive/{zen_tag}.tar.gz",
+            unpack=True,
+        )
         update_file('zen-kernels.nix', zen_version, zen_suffix, zen_hash)
