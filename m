From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchRepoProject: do not put openssh on PATH
Date: Tue, 01 Dec 2026 16:57:10 +0000
Message-ID: <596177.patch.cb406a835a88@nixpkgs.nixlore.dev>
In-Reply-To: <596177@nixpkgs.nixlore.dev>
References: <596177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596177/commits/cb406a835a88e1811618b4f38d7bcb6af97e7208
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`repo sync` runs `ssh -V` before it fetches. When the build UID has no
passwd entry, as with `auto-allocate-uids`, OpenSSH stops with
"No user exists for uid ..." and `repo` exits:

    fatal: unable to detect ssh version (code=255, ...)

The fetcher cannot use ssh: `HOME` is the build directory and
`SSH_AUTH_SOCK` is not passed in, so no key is available. Use a `gitRepo`
without `openssh`. When `ssh` is not found, `repo` does not use it and
the sync continues.

The fixed-output hashes of `tests.fetchRepoProject` do not change.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/fetchrepoproject/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchrepoproject/default.nix b/pkgs/build-support/fetchrepoproject/default.nix
index 9d3005b92078..a8cf16ead20d 100644
--- a/pkgs/build-support/fetchrepoproject/default.nix
+++ b/pkgs/build-support/fetchrepoproject/default.nix
@@ -75,7 +75,7 @@ lib.fetchers.withNormalizedHash { } (
     ];
 
     nativeBuildInputs = [
-      gitRepo
+      (gitRepo.override { openssh = null; })
       cacert
     ];
 
