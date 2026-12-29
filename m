From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/languages-frameworks: add bash.section.md
Date: Tue, 29 Dec 2026 15:17:48 +0000
Message-ID: <608969.patch.46d7b702992e@nixpkgs.nixlore.dev>
In-Reply-To: <608969@nixpkgs.nixlore.dev>
References: <608969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608969/commits/46d7b702992e7ae11bc7c0b6dfcaff9c6aafa67b
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds documentation on how to package bash scripts. So far,
there was no good documentation for it in nixpkgs. I used (my) blog
post [0] as inspiration but adjusted it to the latest nixpkgs standards.

This was created at the NixOS Documentation Workshop at 40C3 in Hamburg.

[0] https://phip1611.de/blog/nix-how-to-package-a-shell-script/
---
 doc/languages-frameworks/bash.section.md | 125 +++++++++++++++++++++++
 doc/nav.json                             |   4 +
 doc/redirects.json                       |  15 +++
 3 files changed, 144 insertions(+)
 create mode 100644 doc/languages-frameworks/bash.section.md

diff --git a/doc/languages-frameworks/bash.section.md b/doc/languages-frameworks/bash.section.md
new file mode 100644
index 000000000000..db0ceab6e432
--- /dev/null
+++ b/doc/languages-frameworks/bash.section.md
@@ -0,0 +1,125 @@
+# Bash scripts (shell scripts) {#sec-language-bash}
+
+Shell scripts, most commonly written for Bash, are a quick way to create small programs and to glue
+other programs together.
+Nixpkgs offers two ways to package them:
+
+- If you write the script inline in a Nix file, use
+  [`writeShellApplication`](#trivial-builder-writeShellApplication).
+- If you have the script as a dedicated file, for example `script.sh` from an upstream project, use
+  [`runCommand`](#trivial-builder-runCommand) with [`wrapProgram`](#fun-wrapProgram) to package the
+  file without changing its code.
+
+Both ways solve the same problem: a script calls other programs, and these runtime dependencies are
+not on the `PATH` of every user.
+Nixpkgs adds them to the `PATH` of the script, so the script runs on any Nix system.
+
+## Write a script inline with `writeShellApplication` {#sec-language-bash-writeShellApplication}
+
+Use this for scripts you write and control yourself:
+
+```nix
+{
+  writeShellApplication,
+  # runtime deps (choose what you need)
+  python3Minimal,
+}:
+writeShellApplication {
+  name = "my-shell-script";
+
+  # $PATH is generated from this.
+  runtimeInputs = [ python3Minimal ];
+
+  text = ''
+    echo hello from script
+    python3 --version
+  '';
+}
+```
+
+The result contains `bin/my-shell-script`.
+The script uses Bash strict mode (`errexit`, `nounset`, and `pipefail`) and sees all its runtime
+dependencies.
+At build time, [ShellCheck](https://www.shellcheck.net/) checks the script for common mistakes.
+Further, `writeShellApplication` sets [`meta.mainProgram`](#var-meta-mainProgram), so `nix run`
+and `lib.getExe` work.
+
+See [](#trivial-builder-writeShellApplication) for all arguments and more information.
+
+### Without checks: `writeShellScriptBin` {#sec-language-bash-writeShellScriptBin}
+
+`writeShellScriptBin` writes the script without any checks or Bash options.
+Set the `PATH` yourself with [`lib.makeBinPath`](#function-library-lib.strings.makeBinPath):
+
+```nix
+{
+  lib,
+  writeShellScriptBin,
+  # runtime deps (choose what you need)
+  python3Minimal,
+}:
+writeShellScriptBin "my-shell-script" ''
+  export PATH="${
+    lib.makeBinPath ([
+      python3Minimal
+    ])
+  }:$PATH"
+
+  echo hello from script
+  python3 --version
+''
+```
+
+See [](#trivial-builder-writeShellScriptBin) for all arguments and more information.
+
+## Wrap a script file with `wrapProgram` {#sec-language-bash-wrapProgram}
+
+Use this for an existing script file that you want to package without changing its code, such as a
+script from another project:
+
+```nix
+{
+  lib,
+  fetchurl,
+  makeWrapper,
+  runCommand,
+  # runtime deps (depend on script)
+  git,
+  gnugrep,
+}:
+let
+  # Your external shell script.
+  src = fetchurl {
+    url = "https://raw.githubusercontent.com/user/repository/v40.0.0/foo.sh";
+    # Replace with the actual hash
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  };
+  binName = "foo";
+  deps = [
+    git
+    gnugrep
+  ];
+in
+runCommand binName
+  {
+    nativeBuildInputs = [ makeWrapper ];
+    meta = {
+      mainProgram = binName;
+    };
+  }
+  ''
+    install -Dm755 ${src} $out/bin/${binName}
+    patchShebangs $out/bin/${binName}
+    wrapProgram $out/bin/${binName} \
+      --prefix PATH : ${lib.makeBinPath deps}
+  ''
+```
+
+The build installs an executable copy of the script to `$out/bin` and wraps it so that it sees
+the environment it needs.
+[`patchShebangs`](#patch-shebangs.sh) replaces a shebang such as `#!/usr/bin/env bash` with a
+store path, which `runCommand` does not do by itself because it skips the fixup phase.
+
+`makeWrapper` is a setup hook, so it must be in `nativeBuildInputs`.
+`wrapProgram` accepts the arguments of [`makeWrapper`](#fun-makeWrapper), except `--argv0` and
+`--inherit-argv0`.
diff --git a/doc/nav.json b/doc/nav.json
index b8f763e83d2d..9dba471a944e 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -121,6 +121,10 @@
               "id": "android",
               "file": "languages-frameworks/android.section.md"
             },
+            {
+              "id": "bash",
+              "file": "languages-frameworks/bash.section.md"
+            },
             {
               "id": "beam",
               "file": "languages-frameworks/beam.section.md"
diff --git a/doc/redirects.json b/doc/redirects.json
index d08bbf7bac4a..f7ab33a608d4 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3371,6 +3371,21 @@
   "building-an-android-application-with-ant": [
     "index.html#building-an-android-application-with-ant"
   ],
+  "sec-language-bash": [
+    "index.html#sec-language-bash"
+  ],
+  "sec-language-bash-writeShellApplication": [
+    "index.html#sec-language-bash-writeShellApplication"
+  ],
+  "sec-language-bash-writeShellScriptBin": [
+    "index.html#sec-language-bash-writeShellScriptBin"
+  ],
+  "sec-language-bash-wrapProgram": [
+    "index.html#sec-language-bash-wrapProgram"
+  ],
+  "sec-language-bash-wrapProgram-env": [
+    "index.html#sec-language-bash-wrapProgram-env"
+  ],
   "sec-beam": [
     "index.html#sec-beam"
   ],
