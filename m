From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] foomatic-db*: drop env workaround for structuredAttrs
Date: Sat, 19 Dec 2026 08:04:11 +0000
Message-ID: <604566.patch.a0052e025771@nixpkgs.nixlore.dev>
In-Reply-To: <604566@nixpkgs.nixlore.dev>
References: <604566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604566/commits/a0052e025771323e5d4725827c73502e01dfa164
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In
https://github.com/NixOS/nixpkgs/commit/bd69b9f65208031dcc2dd12aae6049673fb646c0
I turned `ppdFileCommands` into a space-separated
list so `patchPpdFilesHook` keeps processing
the list while `__structuredAttrs` is enabled.
With
https://github.com/NixOS/nixpkgs/commit/fb6f669a287c6bd104da5a990c3adaa781bf2ea2
this is (still harmless, but also) no longer necessary.
---
 pkgs/by-name/fo/foomatic-db-ppds/package.nix | 2 +-
 pkgs/by-name/fo/foomatic-db/package.nix      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db-ppds/package.nix b/pkgs/by-name/fo/foomatic-db-ppds/package.nix
index 7d1002da55dd..ea691ab0511a 100644
--- a/pkgs/by-name/fo/foomatic-db-ppds/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-ppds/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation {
 
   # Comments indicate the respective
   # package the command is contained in.
-  env.ppdFileCommands = lib.join " " [
+  ppdFileCommands = [
     "cat" # coreutils
     "echo" # coreutils
     "foomatic-rip" # cups-filters or foomatic-filters
diff --git a/pkgs/by-name/fo/foomatic-db/package.nix b/pkgs/by-name/fo/foomatic-db/package.nix
index 168399586bb0..f9a3ad288f0d 100644
--- a/pkgs/by-name/fo/foomatic-db/package.nix
+++ b/pkgs/by-name/fo/foomatic-db/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Comments indicate the respective
   # package the command is contained in.
-  env.ppdFileCommands = lib.join " " [
+  ppdFileCommands = [
     "cat" # coreutils
     "date"
     "printf" # coreutils
