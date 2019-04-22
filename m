From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Let tup passthrough NIX env vars
Date: Mon, 22 Apr 2019 10:23:03 +0000
Message-ID: <60016.patch.d7d252bf39c4@nixpkgs.nixlore.dev>
In-Reply-To: <60016@nixpkgs.nixlore.dev>
References: <60016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60016/commits/d7d252bf39c4fbcaa6a5b9e38437f0db5d5b9f5b
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/tup/default.nix      |  2 +
 .../tup/tup_passthrough_nix_env.patch         | 58 +++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/tup/tup_passthrough_nix_env.patch

diff --git a/pkgs/development/tools/build-managers/tup/default.nix b/pkgs/development/tools/build-managers/tup/default.nix
index 19256e39c33c..c7b34abdf5ab 100644
--- a/pkgs/development/tools/build-managers/tup/default.nix
+++ b/pkgs/development/tools/build-managers/tup/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ fuse pcre ];
 
+  patches = [ ./tup_passthrough_nix_env.patch ];
+
   configurePhase = ''
     sed -i 's/`git describe`/v${version}/g' src/tup/link.sh
     sed -i 's/pcre-confg/pkg-config pcre/g' Tupfile Tuprules.tup
diff --git a/pkgs/development/tools/build-managers/tup/tup_passthrough_nix_env.patch b/pkgs/development/tools/build-managers/tup/tup_passthrough_nix_env.patch
new file mode 100644
index 000000000000..d130760dbe94
--- /dev/null
+++ b/pkgs/development/tools/build-managers/tup/tup_passthrough_nix_env.patch
@@ -0,0 +1,58 @@
+diff --git a/src/tup/environ.c b/src/tup/environ.c
+index c68a3f19..5ed728c8 100644
+--- a/src/tup/environ.c
++++ b/src/tup/environ.c
+@@ -22,6 +22,9 @@
+ #include "entry.h"
+ #include "db.h"
+ 
++#include <stdio.h>
++#include <string.h>
++
+ static const char *default_env[] = {
+ /* NOTE: Please increment PARSER_VERSION if these are modified */
+ 	"PATH",
+@@ -44,15 +47,40 @@ static const char *default_env[] = {
+ /* NOTE: Please increment PARSER_VERSION if these are modified */
+ };
+ 
++extern char **environ;
++
++static int environ_add_var(struct tupid_entries *root, const char *var)
++{
++	struct tup_entry *tent;
++	if(tup_db_findenv(var, &tent) < 0)
++		return -1;
++	if(tupid_tree_add_dup(root, tent->tnode.tupid) < 0)
++		return -1;
++	return 0;
++}
++
+ int environ_add_defaults(struct tupid_entries *root)
+ {
+ 	unsigned int x;
+-	struct tup_entry *tent;
++	char **env;
++	char *prefix;
+ 	for(x=0; x<sizeof(default_env) / sizeof(default_env[0]); x++) {
+-		if(tup_db_findenv(default_env[x], &tent) < 0)
++		if(environ_add_var(root, default_env[x]) < 0)
+ 			return -1;
+-		if(tupid_tree_add_dup(root, tent->tnode.tupid) < 0)
++	}
++	for(env=environ; *env; ++env) {
++		if(strncmp("NIX_", *env, 4)) {
++			continue;
++		}
++
++		for (x=0; (*env)[x] && (*env)[x] != '='; ++x) {}
++		prefix = strndup(*env, x);
++
++		if(environ_add_var(root, prefix) < 0)  {
++			free(prefix);
+ 			return -1;
++		}
++		free(prefix);
+ 	}
+ 	return 0;
+ }
