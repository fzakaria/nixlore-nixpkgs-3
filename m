From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fetchgit: refuse to make reftable repos deterministic
Date: Mon, 30 Nov 2026 16:43:30 +0000
Message-ID: <595660.patch.284af9e62022@nixpkgs.nixlore.dev>
In-Reply-To: <595660@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660/commits/284af9e62022ad4305fbc20e4a90082cdd92891f
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130164330.j6CTVj4Cu3HdSgbtZi89i29EanD2q3kZa9q2-MK1kJg@z>

The `make_deterministic_repo` function for fetchgit doesn't work if the
repository in question is using reftables.  This might happen due to
some misplaced default Git configuration, e.g. from a bad `gitConfig`
value passed in the `config` argument to Nixpkgs, or from using Git v3
or later.

Rather than attempt to make such a repository deterministic, resulting
in harder-to-diagnose hash mismatch errors, just fail entirely.
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 112593d9d377..7676d5cc3201 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -316,6 +316,15 @@ make_deterministic_repo(){
     # run in sub-shell to not touch current working directory
     (
     cd "$repo"
+
+    # Detect and fail if the repo uses reftables, as this function doesn't
+    # (yet) make those deterministic.
+    if [[ -e .git/reftable ]]; then
+        echo 'cannot make a reftable-based Git repository deterministic' >&2
+        echo 'consider setting `GIT_DEFAULT_REF_FORMAT=files` in your derivation environment' >&2
+        exit 65 # EX_DATAERR
+    fi
+
     # Remove files that contain timestamps or otherwise have non-deterministic
     # properties.
     if [ -f .git ]; then
