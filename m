From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeWrapper: document invocation flags
Date: Sun, 12 Jun 2016 14:00:10 +0000
Message-ID: <16173.patch.98e5982d8b48@nixpkgs.nixlore.dev>
In-Reply-To: <16173@nixpkgs.nixlore.dev>
References: <16173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16173/commits/98e5982d8b48b5c893a1ba17883d68e8bf15ca59
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always forget how to use makeWrapper. Instead of scanning other
packages for the usage or reading the code, document the usage directly
in the header of makeWrapper.
---
 .../build-support/setup-hooks/make-wrapper.sh | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index 7d0f88abb855..5d6c1c6de4d2 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -1,3 +1,40 @@
+#!bash
+# Usage: makeWrapper <original> <wrapper> [OPTIONS]
+#
+# Builds a wrapper script that executes a number of commands before executing
+# the <original> program.
+#
+# Options:
+#
+#   --set <name> <value>
+#     Adds the given environment variable
+#
+#   --unset <name>
+#     Removes the given environment variable
+#
+#   --run <command>
+#     Adds a pre-command to be executed. It can also be used to append flags
+#     to the $extraFlagsArray.
+#
+#   --suffix, --prefix <name> <separator> <value>
+#     Appends / prepends the <value> to the <name> environment variable,
+#     separated by the <separator>.
+#
+#   --suffix-each <name> <separator> "<value1> ..."
+#     Appends all the space-separated values to the <name> environment
+#     variable, separated by the <separator>.
+#
+#   --suffix-contents, --prefix-contents <name> <separator> <filename>
+#     Appens / prepents the content of <filename> to the <name> environment
+#     variable, seprated by the <separator>.
+#
+#   --add-flags "<flag1> ..."
+#     Prepends the space-separated flags to the execution of the program.
+#
+#   --argv0 <executable>
+#     Sets $0 value to <executable> during execution. Useful to hide the
+#     .wrapper postfix.
+#
 makeWrapper() {
     local original=$1
     local wrapper=$2
