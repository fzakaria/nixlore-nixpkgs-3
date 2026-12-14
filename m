From: "pcressant" <patrick.cressant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: disable brltty support for the NixOS test runner
Date: Mon, 14 Dec 2026 20:59:35 +0000
Message-ID: <602486.patch.cc28886ee062@nixpkgs.nixlore.dev>
In-Reply-To: <602486@nixpkgs.nixlore.dev>
References: <602486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602486/commits/cc28886ee0626f503b5b2898dc152e218c0cf50d
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/qe/qemu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index be5822e4ef36..e7b90d2b9db6 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -96,7 +96,7 @@
   capstone,
   valgrindSupport ? false,
   valgrind-light,
-  brlttySupport ? !minimal && !stdenv.hostPlatform.isDarwin,
+  brlttySupport ? !minimal && !stdenv.hostPlatform.isDarwin && !nixosTestRunner,
   brltty,
   pluginsSupport ? !stdenv.hostPlatform.isStatic,
   enableDocs ? !minimal || toolsOnly,
