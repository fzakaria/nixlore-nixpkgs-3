From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: disable flaky subtest
Date: Wed, 23 Dec 2026 16:00:37 +0000
Message-ID: <606530.patch.87c831d1f07e@nixpkgs.nixlore.dev>
In-Reply-To: <606530@nixpkgs.nixlore.dev>
References: <606530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606530/commits/87c831d1f07e440e1ffb0651f36fa59a894b8b7c
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems there's a race condition in one of the t7450 subtests, so disable
that test, including a link to the upstream bug report.
---
 pkgs/by-name/gi/git/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index eac3068789b6..6920494834d3 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -570,6 +570,8 @@ stdenv.mkDerivation (finalAttrs: {
     disable_test t4122-apply-symlink-inside
     disable_test t7513-interpret-trailers
     disable_test t2200-add-update
+    # https://lore.kernel.org/git/ayu8CNGgOjhqgMyz@jarvis.dinwoodie.org/
+    disable_test t7450-bad-git-dotfiles 'submodule git dir nesting detection must work with parallel cloning'
 
     # Fails when run with GIT_TEST_INSTALLED, that is, when we're testing an
     # installed package rather than the build output prior to installation.
