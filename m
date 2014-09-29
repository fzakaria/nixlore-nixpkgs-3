From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: Remove initialization of exported functions.
Date: Mon, 29 Sep 2014 09:38:32 +0000
Message-ID: <4316.patch.6b032bc7e06d@nixpkgs.nixlore.dev>
In-Reply-To: <4316@nixpkgs.nixlore.dev>
References: <4316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4316/commits/6b032bc7e06d237ea4af2bdaa82a383a8588ac47
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why fixing a parser of some feature when the actual feature is rarely
used, not POSIX shell compliant and can be even implemented selectively
in shell scripts that need it?

IMHO, it's the only sane fix for this vulnerability, because even if the
parser is someday "fixed enough" so that most cases are _believed_ to be
non-exploitable, the feature itself still allows things such as:

env echo='() { printf "vulnerable\n"; }' bash -c "echo not vulnerable"

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/shells/bash/default.nix      |  4 +-
 pkgs/shells/bash/shellshock.patch | 83 +++++++++++++++++++++++++++++++
 2 files changed, 86 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/shells/bash/shellshock.patch

diff --git a/pkgs/shells/bash/default.nix b/pkgs/shells/bash/default.nix
index 5181da77f3a0..58e98a275382 100644
--- a/pkgs/shells/bash/default.nix
+++ b/pkgs/shells/bash/default.nix
@@ -34,7 +34,9 @@ stdenv.mkDerivation rec {
           inherit sha256;
         };
     in
-      import ./bash-4.2-patches.nix patch) ++ [ ./cve-2014-7169.patch ];
+      import ./bash-4.2-patches.nix patch) ++ [
+        ./cve-2014-7169.patch ./shellshock.patch
+      ];
 
   crossAttrs = {
     configureFlags = baseConfigureFlags +
diff --git a/pkgs/shells/bash/shellshock.patch b/pkgs/shells/bash/shellshock.patch
new file mode 100644
index 000000000000..b55516d2ad80
--- /dev/null
+++ b/pkgs/shells/bash/shellshock.patch
@@ -0,0 +1,83 @@
+From 37783aef036c64123db409728a681a1106133f99 Mon Sep 17 00:00:00 2001
+From: aszlig <aszlig@redmoonstudios.org>
+Date: Mon, 29 Sep 2014 11:06:55 +0200
+Subject: [PATCH] variables: Don't define exported functions.
+
+As POSIX shells do not have support for this, I think this is currently
+the best way to deal with Shellshock because the functionality of
+exporting functions is rarely used. And if someone _really_ needs that
+functionality, (s)he can still eval the variable selectively.
+
+Fixing the parser however is going to be like patching a window that's
+broken into a lot of tiny glass shards.
+
+Signed-off-by: aszlig <aszlig@redmoonstudios.org>
+---
+ variables.c | 45 ---------------------------------------------
+ 1 file changed, 45 deletions(-)
+
+diff --git variables.c variables.c
+index d7c6d10..8321018 100644
+--- variables.c
++++ variables.c
+@@ -336,50 +336,6 @@ initialize_shell_variables (env, privmode)
+ 
+       temp_var = (SHELL_VAR *)NULL;
+ 
+-      /* If exported function, define it now.  Don't import functions from
+-	 the environment in privileged mode. */
+-      if (privmode == 0 && read_but_dont_execute == 0 && STREQN ("() {", string, 4))
+-	{
+-	  string_length = strlen (string);
+-	  temp_string = (char *)xmalloc (3 + string_length + char_index);
+-
+-	  strcpy (temp_string, name);
+-	  temp_string[char_index] = ' ';
+-	  strcpy (temp_string + char_index + 1, string);
+-
+-	  /* Don't import function names that are invalid identifiers from the
+-	     environment. */
+-	  if (legal_identifier (name))
+-	    parse_and_execute (temp_string, name, SEVAL_NONINT|SEVAL_NOHIST|SEVAL_FUNCDEF|SEVAL_ONECMD);
+-
+-	  if (temp_var = find_function (name))
+-	    {
+-	      VSETATTR (temp_var, (att_exported|att_imported));
+-	      array_needs_making = 1;
+-	    }
+-	  else
+-	    report_error (_("error importing function definition for `%s'"), name);
+-	}
+-#if defined (ARRAY_VARS)
+-#  if 0
+-      /* Array variables may not yet be exported. */
+-      else if (*string == '(' && string[1] == '[' && string[strlen (string) - 1] == ')')
+-	{
+-	  string_length = 1;
+-	  temp_string = extract_array_assignment_list (string, &string_length);
+-	  temp_var = assign_array_from_string (name, temp_string);
+-	  FREE (temp_string);
+-	  VSETATTR (temp_var, (att_exported | att_imported));
+-	  array_needs_making = 1;
+-	}
+-#  endif
+-#endif
+-#if 0
+-      else if (legal_identifier (name))
+-#else
+-      else
+-#endif
+-	{
+ 	  temp_var = bind_variable (name, string, 0);
+ 	  if (temp_var)
+ 	    {
+@@ -389,7 +345,6 @@ initialize_shell_variables (env, privmode)
+ 		VSETATTR (temp_var, (att_exported | att_imported | att_invisible));
+ 	      array_needs_making = 1;
+ 	    }
+-	}
+ 
+       name[char_index] = '=';
+       /* temp_var can be NULL if it was an exported function with a syntax
+-- 
+2.1.0
