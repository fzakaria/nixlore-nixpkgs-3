From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] zitadel: vendor the setup patch for 2.71 databases
Date: Thu, 31 Dec 2026 20:53:42 +0000
Message-ID: <609953.patch.396e61ce6668@nixpkgs.nixlore.dev>
In-Reply-To: <609953@nixpkgs.nixlore.dev>
References: <609953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609953/commits/396e61ce6668280cf3043289b6739cdbdd655dbc
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231205342.t9V6JfqgJLKjv-kbSlDivWVJqmpdgukPdNJcjSWbUFA@z>

Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/zi/zitadel/package.nix           | 12 +++--
 .../zitadel/setup-create-command2-type.patch  | 44 +++++++++++++++++++
 2 files changed, 49 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/zi/zitadel/setup-create-command2-type.patch

diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index 493e2a1e7e22..ac4c7107b00a 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -3,7 +3,6 @@
   buildGoModule,
   callPackage,
   fetchFromGitHub,
-  fetchpatch2,
   lib,
 
   buf,
@@ -115,13 +114,12 @@ buildGoModule rec {
 
   patches = [
     # Fix setup of databases created by 2.71.x, which fails at step 64 with
-    # "type eventstore.command2[] does not exist".
+    # "type eventstore.command2[] does not exist". Upstream closed the pull
+    # request without merging it, because it supports upgrading to 4.x only
+    # by way of 3.4.x, which is not packaged here.
     # https://github.com/zitadel/zitadel/issues/13039
-    (fetchpatch2 {
-      name = "zitadel-setup-create-command2-type.patch";
-      url = "https://github.com/zitadel/zitadel/commit/c4ac8a10324a6f4fcbaaf44b5aa4c97ceb2411df.patch?full_index=1";
-      hash = "sha256-/ptaQgaCIVElv1xpEjd+HEr761FtnV9mheNW+mnqyZU=";
-    })
+    # https://github.com/zitadel/zitadel/pull/13040
+    ./setup-create-command2-type.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/zi/zitadel/setup-create-command2-type.patch b/pkgs/by-name/zi/zitadel/setup-create-command2-type.patch
new file mode 100644
index 000000000000..fdbe8cc290df
--- /dev/null
+++ b/pkgs/by-name/zi/zitadel/setup-create-command2-type.patch
@@ -0,0 +1,44 @@
+From c4ac8a10324a6f4fcbaaf44b5aa4c97ceb2411df Mon Sep 17 00:00:00 2001
+From: Byte Flavour <synapse@byteflavour.dev>
+Date: Tue, 3 Nov 2026 22:39:47 +0100
+Subject: [PATCH] fix(setup): create eventstore.command2 in step 64
+
+Step 64 uses eventstore.command2, which step 40 creates on new databases
+and step 70 on existing ones. But databases set up before #12261 skip
+step 40 as already done, and step 70 runs after step 64, so setup fails
+with "type eventstore.command2[] does not exist" on every database that
+never ran step 64, for example v2.71.x ones.
+
+Create the type in step 64 as well, with the same idempotent block as
+step 70.
+
+Assisted-by: Claude Code (Claude Opus 5.5)
+---
+ cmd/setup/64.sql | 17 +++++++++++++++++
+ 1 file changed, 17 insertions(+)
+
+diff --git a/cmd/setup/64.sql b/cmd/setup/64.sql
+index 6a6a41db4101ef222d4a61a2f3cdef8f0d8647fb..81cbbc89923cbc00ddc71256b7078246be66bfd2 100644
+--- a/cmd/setup/64.sql
++++ b/cmd/setup/64.sql
+@@ -1,3 +1,20 @@
++-- represents an event to be created.
++DO $$ BEGIN
++    CREATE TYPE eventstore.command2 AS (
++        instance_id TEXT
++        , aggregate_type TEXT
++        , aggregate_id TEXT
++        , command_type TEXT
++        , revision INT2
++        , payload JSONB
++        , creator TEXT
++        , owner TEXT
++        , enforce_owner BOOLEAN
++    );
++EXCEPTION
++    WHEN duplicate_object THEN null;
++END $$;
++
+ DO $$ BEGIN
+     CREATE TYPE eventstore.latest_command AS (
+         instance_id TEXT
