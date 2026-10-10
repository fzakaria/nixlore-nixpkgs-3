From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] gitMinimal: use the bin output of git
Date: Sat, 10 Oct 2026 20:49:58 +0000
Message-ID: <572595.patch.b667af4d002d@nixpkgs.nixlore.dev>
In-Reply-To: <572595@nixpkgs.nixlore.dev>
References: <572595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572595/commits/b667af4d002d2b8310fde7c73f1eb5523863bd0e
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bin output of git has no perl or python, so it can replace the
separate minimal build. A closure that has both git and gitMinimal now
holds one git instead of two.

gitMinimal goes from 153.5 MiB to 154.5 MiB on x86_64-linux. It now has
pcre2, and it no longer refers to the html manual.

Assisted-by: Claude Code (claude-fable-5-2)
---
 pkgs/by-name/gi/gitMinimal/package.nix | 28 +++-----------------------
 1 file changed, 3 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/gi/gitMinimal/package.nix b/pkgs/by-name/gi/gitMinimal/package.nix
index 50ee182426e0..feb848c52a2a 100644
--- a/pkgs/by-name/gi/gitMinimal/package.nix
+++ b/pkgs/by-name/gi/gitMinimal/package.nix
@@ -1,25 +1,3 @@
-{
-  git,
-  stdenv,
-  buildPackages,
-  curl,
-  curlMinimal,
-  ...
-}@args:
-git.override (
-  {
-    withManual = false;
-    osxkeychainSupport = false;
-    pythonSupport = false;
-    perlSupport = false;
-    withpcre2 = false;
-    cargo = buildPackages.cargo.override { auditable = false; }; # Break `cargo-auditable` -> `fetch-cargo-vendor` -> `nix-prefetch-git` -> `gitMinimal` cycle`
-    curl = if stdenv.hostPlatform.isFreeBSD then curlMinimal else curl; # Needed for FreeBSD bootstrap
-  }
-  // removeAttrs args [
-    "git"
-    "cargo"
-    "curl"
-    "curlMinimal"
-  ]
-)
+# the perl and python commands of git are in its out output, so its bin
+# output is minimal. Use gitBootstrap where a dependency on rustc is a cycle.
+{ git, ... }@args: (git.override (removeAttrs args [ "git" ])).bin
