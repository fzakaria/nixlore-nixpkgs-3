From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: add optional hook to execute
Date: Wed, 15 May 2019 21:30:16 +0000
Message-ID: <61553.patch.f5a65804959b@nixpkgs.nixlore.dev>
In-Reply-To: <61553@nixpkgs.nixlore.dev>
References: <61553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61553/commits/f5a65804959bfe0f4a212527f38996fcd6cbd89c
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables more detailed tracing of stdenv compile flags, for example
generating a compile_commands.json database for a c/c++ project.

	$ NIX_CC_WRAPPER_HOOK=./cc-hook make

	jq '{arguments: $ARGS.positional, directory: $ARGS.named.pwd, file: $ARGS.positional[] | select(endswith(".cc"))}' \
	    -n --arg pwd "$PWD" --args -- "$@"
---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index bb7890100087..457b9a0d0c18 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -179,6 +179,15 @@ if (( "${NIX_DEBUG:-0}" >= 1 )); then
 fi
 
 PATH="$path_backup"
+
+# Optionally run external hook.
+if [ -n "${NIX_CC_WRAPPER_HOOK:-}" ]; then
+    "$NIX_CC_WRAPPER_HOOK" @prog@ \
+        ${extraBefore+"${extraBefore[@]}"} \
+        ${params+"${params[@]}"} \
+        ${extraAfter+"${extraAfter[@]}"}
+fi
+
 # Old bash workaround, see above.
 exec @prog@ \
     ${extraBefore+"${extraBefore[@]}"} \
