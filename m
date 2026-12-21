From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] linux/kernel: port the two-pass make config driver from Perl to Python
Date: Mon, 21 Dec 2026 23:11:47 +0000
Message-ID: <605757.patch.56ff6d124bf5@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/56ff6d124bf54852e8663c384df1fc134e6dc376
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep both interactive make config passes and the final check of
requested values. This isolates the language change from subsequent
changes to how Kconfig resolves defaults.

Assisted-by: Codex with GPT-6.3-astra
---
 nixos/modules/system/boot/kernel_config.nix   |   2 +-
 .../linux/kernel/generate-config.pl           | 182 ------------------
 .../linux/kernel/generate-config.py           | 160 +++++++++++++++
 pkgs/os-specific/linux/kernel/generic.nix     |   7 +-
 4 files changed, 164 insertions(+), 187 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/kernel/generate-config.pl
 create mode 100644 pkgs/os-specific/linux/kernel/generate-config.py

diff --git a/nixos/modules/system/boot/kernel_config.nix b/nixos/modules/system/boot/kernel_config.nix
index a0065f73314d..88013431c730 100644
--- a/nixos/modules/system/boot/kernel_config.nix
+++ b/nixos/modules/system/boot/kernel_config.nix
@@ -123,7 +123,7 @@ in
       '';
       description = ''
         The result of converting the structured kernel configuration in settings
-        to an intermediate string that can be parsed by generate-config.pl to
+        to an intermediate string that can be parsed by generate-config.py to
         answer the kernel `make defconfig`.
       '';
     };
diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
deleted file mode 100644
index 173a899292c3..000000000000
--- a/pkgs/os-specific/linux/kernel/generate-config.pl
+++ /dev/null
@@ -1,182 +0,0 @@
-# This script runs `make config' to generate a Linux kernel
-# configuration file.  For each question (i.e. kernel configuration
-# option), unless an override is provided, it answers "m" if possible,
-# and otherwise uses the default answer (as determined by the default
-# config for the architecture).  Overrides are read from the file
-# $KERNEL_CONFIG, which on each line contains an option name and an
-# answer, e.g. "EXT2_FS_POSIX_ACL y".  A name without an answer means
-# an empty string.  The script warns about ignored options in
-# $KERNEL_CONFIG, and barfs if `make config' selects another answer
-# for an option than the one provided in $KERNEL_CONFIG.
-
-use strict;
-use IPC::Open2;
-use Cwd;
-
-# exported via nix
-my $debug = $ENV{'DEBUG'};
-my $autoModules = $ENV{'AUTO_MODULES'};
-my $preferBuiltin = $ENV{'PREFER_BUILTIN'};
-my $ignoreConfigErrors = $ENV{'ignoreConfigErrors'};
-my $buildRoot = $ENV{'BUILD_ROOT'};
-my $makeFlags = $ENV{'MAKE_FLAGS'};
-$SIG{PIPE} = 'IGNORE';
-
-# Read the answers.
-my %answers;
-my %requiredAnswers;
-open ANSWERS, "<$ENV{KERNEL_CONFIG}" or die "Could not open answer file";
-while (<ANSWERS>) {
-    chomp;
-    s/#.*//;
-    if (/^\s*([A-Za-z0-9_]+)(\?)?(?:\s+(.*\S))?\s*$/) {
-        if (defined $3) {
-            $answers{$1} = $3;
-        } else {
-            $answers{$1} = "";
-        }
-        $requiredAnswers{$1} = !(defined $2);
-    } elsif (!/^\s*$/) {
-        die "invalid config line: $_";
-    }
-}
-close ANSWERS;
-
-sub runConfig {
-
-    # Run `make config'.
-    #
-    # We have to pass through the target toolchain, because `make config` checks them for versions. This is
-    # required to get clang LTO working, among other things.
-    my $pid = open2(\*IN, \*OUT,
-                    "make -C $ENV{SRC} O=$buildRoot config"
-                    . " SHELL=bash ARCH=$ENV{ARCH} CROSS_COMPILE=$ENV{CROSS_COMPILE}"
-                    . " $makeFlags");
-
-    # Parse the output, look for questions and then send an
-    # appropriate answer.
-    my $line = ""; my $s;
-    my %choices = ();
-
-    my ($prevQuestion, $prevName);
-
-    while (!eof IN) {
-        read IN, $s, 1 or next;
-        $line .= $s;
-
-        #print STDERR "LINE: $line\n";
-
-        if ($s eq "\n") {
-            print STDERR "GOT: $line" if $debug;
-
-            # Remember choice alternatives ("> 1. bla (FOO)" or " 2. bla (BAR) (NEW)").
-            if ($line =~ /^\s*>?\s*(\d+)\.\s+.*?\(([A-Za-z0-9_]+)\)(?:\s+\(NEW\))?\s*$/) {
-                $choices{$2} = $1;
-            } else {
-                # The list of choices has ended without us being
-                # asked. This happens for options where only one value
-                # is valid, for instance. The results can foul up
-                # later options, so forget about it.
-                %choices = ();
-            }
-
-            $line = "";
-        }
-
-        elsif ($line =~ /###$/) {
-            # The config program is waiting for an answer.
-
-            # Is this a regular question? ("bla bla (OPTION_NAME) [Y/n/m/...] ")
-            if ($line =~ /(.*) \(([A-Za-z0-9_]+)\) \[(.*)\].*###$/) {
-                my $question = $1; my $name = $2; my $alts = $3;
-                my $answer = "";
-                # Build everything as a module if possible.
-                $answer = "m" if $autoModules && $alts =~ qr{\A(\w/)+m/(\w/)*\?\z} && !($preferBuiltin && $alts =~ /Y/);
-                $answer = $answers{$name} if defined $answers{$name};
-                print STDERR "QUESTION: $question, NAME: $name, ALTS: $alts, ANSWER: $answer\n" if $debug;
-                print OUT "$answer\n";
-                die "repeated question: $question" if $prevQuestion && $prevQuestion eq $question && $name eq $prevName;
-                $prevQuestion = $question;
-                $prevName = $name;
-            }
-
-            # Is this a choice? ("choice[1-N]: ")
-            elsif ($line =~ /choice\[(.*)\]: ###$/) {
-                my $answer = "";
-                foreach my $name (keys %choices) {
-                    if (($answers{$name} || "") eq "y") {
-                        if ($answer eq "") {
-                            $answer = $choices{$name};
-                        } else {
-                            die "conflicting answers!"
-                        }
-                    }
-                }
-                print STDERR "CHOICE: $1, ANSWER: $answer\n" if $debug;
-                print OUT "$answer\n" if $1 =~ /-/;
-            }
-
-            # Some questions lack the option name ("bla bla [Y/n/m/...] ").
-            elsif ($line =~ /(.*) \[(.*)\] ###$/) {
-                print OUT "\n";
-            }
-
-            else {
-                warn "don't know how to answer this question: $line\n";
-                print OUT "\n";
-            }
-
-            $line = "";
-            %choices = ();
-        }
-    }
-
-    close IN;
-    waitpid $pid, 0;
-}
-
-# Run `make config' several times to converge on the desired result.
-# (Some options may only become available after other options are
-# set in a previous run.)
-runConfig;
-runConfig;
-
-# Read the final .config file and check that our answers are in
-# there.  `make config' often overrides answers if later questions
-# cause options to be selected.
-#
-# The same pass rewrites the options we answered with an empty string.
-# `make config' reads an empty answer as "keep the default", so a
-# non-empty defconfig value such as CONFIG_LOCALVERSION="-v8" survives
-# and we overwrite it here.  Options missing from .config stay missing,
-# so the check below reports them as unused.
-my %config;
-{
-    local @ARGV = ("$buildRoot/.config");
-    local $^I = ""; # edit in place
-    while (<>) {
-        if (/^CONFIG_([^=]+)=/ && exists $answers{$1} && $answers{$1} eq "") {
-            $_ = "CONFIG_$1=\"\"\n";
-        }
-        chomp(my $line = $_);
-        if ($line =~ /^CONFIG_([A-Za-z0-9_]+)="(.*)"$/) {
-            # String options have double quotes, e.g. 'CONFIG_NLS_DEFAULT="utf8"' and allow escaping.
-            ($config{$1} = $2) =~ s/\\([\\"])/$1/g;
-        } elsif ($line =~ /^CONFIG_([A-Za-z0-9_]+)=(.*)$/) {
-            $config{$1} = $2;
-        } elsif ($line =~ /^# CONFIG_([A-Za-z0-9_]+) is not set$/) {
-            $config{$1} = "n";
-        }
-        print;
-    }
-}
-
-my $ret = 0;
-foreach my $name (sort (keys %answers)) {
-    my $f = $requiredAnswers{$name} && $ignoreConfigErrors ne "1"
-        ? sub { warn "error: " . $_[0]; $ret = -1; } : sub { warn "warning: " . $_[0]; };
-    &$f("unused option: $name\n") unless defined $config{$name};
-    &$f("option not set correctly: $name (wanted '$answers{$name}', got '$config{$name}')\n")
-        if $config{$name} && $config{$name} ne $answers{$name};
-}
-exit $ret;
diff --git a/pkgs/os-specific/linux/kernel/generate-config.py b/pkgs/os-specific/linux/kernel/generate-config.py
new file mode 100644
index 000000000000..ee554b8e9349
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/generate-config.py
@@ -0,0 +1,160 @@
+"""Answer make config prompts using the architecture defaults and Nixpkgs overrides."""
+
+import os
+import re
+import shlex
+import subprocess
+import sys
+from pathlib import Path
+
+
+def read_settings(path):
+    settings = {}
+    for line in path.read_text().splitlines():
+        line = line.partition("#")[0].strip()
+        if not line:
+            continue
+        match = re.fullmatch(r"([A-Za-z0-9_]+)(\??)(?:\s+(.*))?", line)
+        if not match:
+            sys.exit(f"invalid config line: {line}")
+        name, optional, value = match.groups()
+        settings[name] = (value or "", bool(optional))
+    return settings
+
+
+def answer_prompts(proc, settings, auto_modules, prefer_builtin):
+    debug = os.environ.get("DEBUG")
+    choices = {}
+    previous = None
+    line = bytearray()
+    while char := proc.stdout.read(1):
+        line.extend(char)
+        if char == b"\n":
+            text = line.decode()
+            if debug:
+                print(f"GOT: {text}", end="", file=sys.stderr)
+            match = re.fullmatch(
+                r"\s*>?\s*(\d+)\.\s+.*?\(([A-Za-z0-9_]+)\)(?:\s+\(NEW\))?\s*", text
+            )
+            if match:
+                choices[match[2]] = match[1]
+            else:
+                choices.clear()
+            line.clear()
+        elif line.endswith(b"###"):
+            text = line.decode()
+            line.clear()
+            answer = ""
+            if match := re.search(r"(.*) \(([A-Za-z0-9_]+)\) \[(.*)\].*###$", text):
+                question, name, alternatives = match.groups()
+                if (
+                    auto_modules
+                    and re.fullmatch(r"(\w/)+m/(\w/)*\?", alternatives)
+                    and not (prefer_builtin and "Y" in alternatives)
+                ):
+                    answer = "m"
+                if name in settings:
+                    answer = settings[name][0]
+                if previous == (question, name):
+                    sys.exit(f"repeated question: {question}")
+                previous = question, name
+            elif match := re.search(r"choice\[(.*)\]: ###$", text):
+                for name, number in choices.items():
+                    if name in settings and settings[name][0] == "y":
+                        if answer:
+                            sys.exit("conflicting answers!")
+                        answer = number
+                if "-" not in match[1]:
+                    choices.clear()
+                    continue
+            elif not re.search(r"(.*) \[(.*)\] ###$", text):
+                print(
+                    f"don't know how to answer this question: {text}", file=sys.stderr
+                )
+            if debug:
+                print(f"QUESTION: {text}, ANSWER: {answer}", file=sys.stderr)
+            proc.stdin.write((answer + "\n").encode())
+            proc.stdin.flush()
+            choices.clear()
+
+
+def run_config(root, settings):
+    command = [
+        "make",
+        "-C",
+        os.environ["SRC"],
+        f"O={root}",
+        "config",
+        "SHELL=bash",
+        "ARCH=" + os.environ["ARCH"],
+        "CROSS_COMPILE=" + os.environ["CROSS_COMPILE"],
+        *shlex.split(os.environ["MAKE_FLAGS"]),
+    ]
+    with subprocess.Popen(
+        command, stdin=subprocess.PIPE, stdout=subprocess.PIPE
+    ) as proc:
+        answer_prompts(
+            proc,
+            settings,
+            os.environ["AUTO_MODULES"] == "1",
+            os.environ["PREFER_BUILTIN"] == "1",
+        )
+
+
+def parse_line(line):
+    if match := re.fullmatch(r"CONFIG_([A-Za-z0-9_]+)=(.*)", line):
+        return match.groups()
+    if match := re.fullmatch(r"# CONFIG_([A-Za-z0-9_]+) is not set", line):
+        return match[1], "n"
+    return None, None
+
+
+def check(config, settings, ignore_errors):
+    actual = {}
+    for line in config:
+        name, value = parse_line(line)
+        if name in settings:
+            if value.startswith('"') and value.endswith('"'):
+                value = re.sub(r'\\(["\\])', r"\1", value[1:-1])
+            actual[name] = value
+
+    failed = False
+    for name, (wanted, optional) in sorted(settings.items()):
+        got = actual.get(name)
+        if got is None:
+            message = f"unused option: {name}"
+        elif got not in ("", "0") and got != wanted:
+            message = (
+                f"option not set correctly: {name} (wanted '{wanted}', got '{got}')"
+            )
+        else:
+            continue
+        warning = optional or ignore_errors
+        print("warning:" if warning else "error:", message, file=sys.stderr)
+        failed |= not warning
+    return failed
+
+
+def main():
+    root = Path(os.environ["BUILD_ROOT"])
+    settings = read_settings(Path(os.environ["KERNEL_CONFIG"]))
+    # The first pass can make additional questions visible in the second.
+    run_config(root, settings)
+    run_config(root, settings)
+
+    # An empty answer keeps the default. Clear explicitly empty strings
+    # after make config, including nonempty architecture defaults.
+    path = root / ".config"
+    config = path.read_text().splitlines()
+    for i, line in enumerate(config):
+        name, _ = parse_line(line)
+        if line.startswith("CONFIG_") and name in settings and settings[name][0] == "":
+            config[i] = f'CONFIG_{name}=""'
+    path.write_text("\n".join(config) + "\n")
+    return (
+        255 if check(config, settings, os.environ["ignoreConfigErrors"] == "1") else 0
+    )
+
+
+if __name__ == "__main__":
+    sys.exit(main())
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index cb5befcab839..d6659c062cdb 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -3,7 +3,6 @@
   pkgsBuildBuild,
   callPackage,
   writeText,
-  perl,
   bison ? null,
   flex ? null,
   gmp ? null,
@@ -170,7 +169,7 @@ lib.makeOverridable (
       pname = "linux-config";
       inherit version;
 
-      generateConfig = ./generate-config.pl;
+      generateConfig = ./generate-config.py;
 
       inherit (kernel) depsBuildBuild nativeBuildInputs;
 
@@ -190,7 +189,7 @@ lib.makeOverridable (
 
       postPatch = kernel.postPatch + ''
         # Patch kconfig to print "###" after every question so that
-        # generate-config.pl from the generic builder can answer them.
+        # generate-config.py from the generic builder can answer them.
         sed -e '/fflush(stdout);/i\printf("###");' -i scripts/kconfig/conf.c
       '';
 
@@ -218,7 +217,7 @@ lib.makeOverridable (
           DEBUG=1 ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix} \
             KERNEL_CONFIG="$buildRoot/kernel-config" AUTO_MODULES=$autoModules \
             PREFER_BUILTIN=$preferBuiltin BUILD_ROOT="$buildRoot" SRC=. MAKE_FLAGS="''${makeFlags[*]@Q}" \
-            perl -w $generateConfig
+            python3 $generateConfig
         ''
         + lib.optionalString stdenv.cc.isClang ''
           if ! grep -Fq CONFIG_CC_IS_CLANG=y $buildRoot/.config; then
