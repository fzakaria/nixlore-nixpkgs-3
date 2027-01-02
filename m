From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-classic: fix cve-2026-160591
Date: Sat, 02 Jan 2027 12:39:04 +0000
Message-ID: <610533.patch.7d8ebf39b4aa@nixpkgs.nixlore.dev>
In-Reply-To: <610533@nixpkgs.nixlore.dev>
References: <610533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610533/commits/7d8ebf39b4aae32613921ec391611fdb20ecde55
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vendor patch from upstream to fix CVE-2026-160591 [0].

See: https://lists.sr.ht/~sircmpwn/vim-classic-announce/%3CDO0GMYGCA70P.1HCV7RZINKOQL@ddevault.org%3E

> We will not be making a new release to include this fix. We request
> that distributions of Vim Classic apply this patch downstream.

[0]: https://nvd.nist.gov/vuln/detail/cve-2026-160591
---
 .../vi/vim-classic/cve-2026-160591.patch      | 42 +++++++++++++++++++
 pkgs/by-name/vi/vim-classic/package.nix       |  4 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/vi/vim-classic/cve-2026-160591.patch

diff --git a/pkgs/by-name/vi/vim-classic/cve-2026-160591.patch b/pkgs/by-name/vi/vim-classic/cve-2026-160591.patch
new file mode 100644
index 000000000000..1ee8b27ad5c6
--- /dev/null
+++ b/pkgs/by-name/vi/vim-classic/cve-2026-160591.patch
@@ -0,0 +1,42 @@
+From 4368c3ba39116f6768fb3ec58289a0d25b6807c7 Mon Sep 17 00:00:00 2001
+From: Drew DeVault <drew@ddevault.org>
+Date: Sat, 2 Jan 2027 08:41:09 +0100
+Subject: [PATCH] Prevent key codes from being set with a modeline
+
+Adapted from Vim upstream:
+
+https://github.com/vim/vim/commit/d94aed75ce6b32b93d5f76e8a748ae1fd93ef268
+
+Note that Vim upstream used AI to assist with the work. I elected not to
+include the test, which I expect is where the AI involvement was most
+present. The body of the fix is trivial.
+
+Signed-off-by: Drew DeVault <drew@ddevault.org>
+---
+ src/option.c | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/src/option.c b/src/option.c
+index 9a03881eff34b2fd0f9e118ea425348f72ed057f..69cb441589796571d7376c44b830dfee6ec63ebd 100644
+--- a/src/option.c
++++ b/src/option.c
+@@ -1501,7 +1501,9 @@ do_set(
+ 	    // Disallow changing some options from modelines.
+ 	    if (opt_flags & OPT_MODELINE)
+ 	    {
+-		if (flags & (P_SECURE | P_NO_ML))
++		// Never allow setting a key code (t_xx or <key>), it changes how typed
++		// characters and responses from the terminal are interpreted.
++		if (opt_idx < 0 || (flags & (P_SECURE | P_NO_ML)))
+ 		{
+ 		    errmsg = N_("E520: Not allowed in a modeline");
+ 		    goto skip;
+@@ -1528,7 +1530,7 @@ do_set(
+ 
+ #ifdef HAVE_SANDBOX
+ 	    // Disallow changing some options in the sandbox
+-	    if (sandbox != 0 && (flags & P_SECURE))
++	    if (sandbox != 0 && (opt_idx < 0 || (flags & P_SECURE)))
+ 	    {
+ 		errmsg = e_not_allowed_in_sandbox;
+ 		goto skip;
diff --git a/pkgs/by-name/vi/vim-classic/package.nix b/pkgs/by-name/vi/vim-classic/package.nix
index 94e3fefae64f..71b5a187c318 100644
--- a/pkgs/by-name/vi/vim-classic/package.nix
+++ b/pkgs/by-name/vi/vim-classic/package.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KXabZtkjYX8SfbDXsFZhSdAf9IcFy/5x2BFQqzSxiu8=";
   };
 
+  patches = [
+    ./cve-2026-160591.patch
+  ];
+
   buildInputs = [
     ncurses
   ];
