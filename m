From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixpkgs-manual: allow overriding Nixpkgs in shell
Date: Fri, 04 Dec 2026 12:55:04 +0000
Message-ID: <597489.patch.d86113c71bd6@nixpkgs.nixlore.dev>
In-Reply-To: <597489@nixpkgs.nixlore.dev>
References: <597489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597489/commits/d86113c71bd6e786c528653f89bfa97978573684
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful in development during which a new package is introduced.
---
 doc/.envrc.example | 2 ++
 doc/README.md      | 7 +++++++
 doc/default.nix    | 4 ++--
 doc/shell.nix      | 5 ++++-
 4 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/doc/.envrc.example b/doc/.envrc.example
index 1d953f4bd735..f7f344eab89e 100644
--- a/doc/.envrc.example
+++ b/doc/.envrc.example
@@ -1 +1,3 @@
 use nix
+# alternatively, unpinned:
+#use nix --arg nixpkgs ../.
diff --git a/doc/README.md b/doc/README.md
index 31f40c416a8d..ebb0b38127e4 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -47,6 +47,13 @@ The `nixpkgs-manual` top-level attribute is—as most packages are—built in th
 The `default.nix` and `shell.nix` in this directory use a different scope.
 For convenience, they use a checkout for which the public cache is populated.
 
+An unpinned dev shell can be obtained:
+
+```ShellSession
+$ cd /path/to/nixpkgs/doc
+$ nix-shell --arg nixpkgs ../.
+```
+
 ### Updating redirects
 
 After adding content or moving it to another page, update the [redirects file](../pkgs/by-name/ni/nixos-render-docs/README.md#redirects-system) within the developer environment:
diff --git a/doc/default.nix b/doc/default.nix
index d77e3c616a5b..17abef146f66 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -1,6 +1,6 @@
 {
-  pkgs ? (import ../ci { }).docPkgs,
-  nixpkgs ? { },
+  pkgs ? (import ../ci { inherit nixpkgs; }).docPkgs,
+  nixpkgs ? null,
 }:
 
 pkgs.callPackage ./doc-support/package.nix { inherit nixpkgs; }
diff --git a/doc/shell.nix b/doc/shell.nix
index fbd4670b9465..e2819c3c2db5 100644
--- a/doc/shell.nix
+++ b/doc/shell.nix
@@ -1 +1,4 @@
-(import ./default.nix { }).shell
+{
+  nixpkgs ? null,
+}:
+(import ./default.nix { inherit nixpkgs; }).shell
