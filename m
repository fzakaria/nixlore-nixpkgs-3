From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] generateShellCompletions: init hook
Date: Mon, 21 Dec 2026 10:25:56 +0000
Message-ID: <605419.patch.bcdeb1ba8064@nixpkgs.nixlore.dev>
In-Reply-To: <605419@nixpkgs.nixlore.dev>
References: <605419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605419/commits/bcdeb1ba8064c3af226beb16ac8820d6d703e606
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../ge/generateShellCompletions/package.nix   |  30 ++
 .../ge/generateShellCompletions/setup-hook.sh | 317 ++++++++++++++++++
 .../tests/attrs-env.nix                       |  39 +++
 .../tests/attrs-program-path.nix              |  36 ++
 .../generateShellCompletions/tests/attrs.nix  |  40 +++
 .../generateShellCompletions/tests/basic.nix  |  30 ++
 .../tests/cross-executable.nix                |  38 +++
 .../tests/cross-windows.nix                   |  35 ++
 .../generateShellCompletions/tests/cross.nix  |  52 +++
 .../tests/dont-unused.nix                     |  28 ++
 .../generateShellCompletions/tests/dont.nix   |  37 ++
 .../ge/generateShellCompletions/tests/env.nix |  34 ++
 .../tests/failures.nix                        | 240 +++++++++++++
 .../tests/outputs.nix                         |  35 ++
 .../tests/post-fixup.nix                      |  31 ++
 .../tests/program.nix                         |  29 ++
 .../tests/shared-script.nix                   |  28 ++
 .../generateShellCompletions/tests/shells.nix |  31 ++
 .../tests/unstructured-attrs.nix              |  29 ++
 pkgs/test/default.nix                         |   2 +
 20 files changed, 1141 insertions(+)
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/package.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/setup-hook.sh
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/attrs-env.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/attrs-program-path.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/attrs.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/basic.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/cross-executable.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/cross-windows.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/cross.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/dont-unused.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/dont.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/env.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/failures.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/outputs.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/post-fixup.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/program.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/shared-script.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/shells.nix
 create mode 100644 pkgs/by-name/ge/generateShellCompletions/tests/unstructured-attrs.nix

diff --git a/pkgs/by-name/ge/generateShellCompletions/package.nix b/pkgs/by-name/ge/generateShellCompletions/package.nix
new file mode 100644
index 000000000000..5c313d943236
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenvNoCC,
+  callPackage,
+  makeSetupHook,
+  installShellFiles,
+}:
+
+# See the header comment in ./setup-hook.sh for example usage.
+makeSetupHook {
+  name = "generate-shell-completions-hook";
+  propagatedBuildInputs = [ installShellFiles ];
+  substitutions = {
+    # The hook refuses to load unless it is a native build input.  There its
+    # host platform is the build platform, and its target platform is the host
+    # platform of the package that uses it.
+    canExecuteHost = lib.boolToString (stdenvNoCC.hostPlatform.canExecute stdenvNoCC.targetPlatform);
+    # Extension of the programs of the package, such as .exe for Windows
+    hostExecutableExtension = stdenvNoCC.targetPlatform.extensions.executable;
+  };
+  passthru.tests = lib.packagesFromDirectoryRecursive {
+    inherit callPackage;
+    directory = ./tests;
+  };
+  meta = {
+    description = "Setup hook that generates shell completions by running a program of the package";
+    maintainers = with lib.maintainers; [ yiyu ];
+    license = lib.licenses.mit;
+  };
+} ./setup-hook.sh
diff --git a/pkgs/by-name/ge/generateShellCompletions/setup-hook.sh b/pkgs/by-name/ge/generateShellCompletions/setup-hook.sh
new file mode 100644
index 000000000000..537b6ffcc1db
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/setup-hook.sh
@@ -0,0 +1,317 @@
+# shellcheck shell=bash
+
+# Setup hook that generates shell completion scripts by running a program the
+# package installs, and installs them with installShellCompletion.
+#
+# Example usage in a derivation:
+#
+#   { ..., generateShellCompletions, ... }:
+#   stdenv.mkDerivation {
+#     ...
+#     nativeBuildInputs = [ generateShellCompletions ];
+#     generateShellCompletionsArgs = [ "completion" "{shell}" ];
+#     meta.mainProgram = "foobar";
+#   }
+#
+# After postInstall, the hook calls generateShellCompletions with these
+# attributes of the derivation, if generateShellCompletionsArgs or
+# generateShellCompletionsEnv is set:
+#
+#   generateShellCompletionsArgs     List of arguments, for <arg>
+#   generateShellCompletionsEnv      List of <name>=<value>, for --env
+#   generateShellCompletionsProgram  Program, for --program
+#   generateShellCompletionsCmd      Command, for --cmd
+#   generateShellCompletionsShells   List of shells, for --shells
+#
+# Set these attributes or call generateShellCompletions yourself, not both.  The
+# build fails if generateShellCompletions never runs.  Setting
+# dontGenerateShellCompletions turns off the call after postInstall, this
+# check, and the check against calls next to the attributes.  The check that
+# generateShellCompletions ran happens after postFixup, so it is skipped when
+# fixupPhase does not run, as with dontFixup or buildCommand.
+#
+# generateShellCompletions [--program <path>] [--cmd <name>] [--shells <list>]
+#                          [--env <name>=<value>]... [--] [<arg>...]
+#
+# Runs the program once for each shell and installs what it prints on stdout as
+# that shell's completion script.  Each `{shell}` in the arguments and in the
+# --env values is replaced with the name of the shell: bash, fish, nushell or
+# zsh.
+#
+#   --program  Program to run, as a path or as a name in $outputBin/bin.
+#              Defaults to meta.mainProgram.
+#   --cmd      Command the completions are for.  It must name an executable in
+#              $outputBin/bin, because bash and fish load completions by
+#              command name.  Defaults to the name of the program.
+#   --shells   Space-separated list of shells.  Defaults to "bash fish zsh".
+#   --env      Environment variable to set for the program, for example
+#              `--env COMPLETE={shell}` for clap or
+#              `--env _FOOBAR_COMPLETE={shell}_source` for click.
+#
+# The build fails if the program exits with a non-zero status, prints nothing,
+# or prints the same script for fish or nushell as for another shell.  When the
+# build platform cannot execute the programs of the package, the arguments are
+# still checked, but the program is not run and no completions are installed.
+
+# The platform check below is only valid for a native build input, so refuse
+# to load from any other position.
+if [[ "${hostOffset-}" != -1 || "${targetOffset-}" != 0 ]]; then
+  nixErrorLog "generateShellCompletions must be in nativeBuildInputs (hostOffset=${hostOffset-unset}, targetOffset=${targetOffset-unset})"
+  return 1
+fi
+
+# Whether the build platform can execute programs built for the host platform
+_generateShellCompletionsCanExecute=@canExecuteHost@
+
+# Extension of programs built for the host platform, such as .exe for Windows
+_generateShellCompletionsExecutableExtension=@hostExecutableExtension@
+
+# Whether generateShellCompletions was called, either explicitly or after
+# postInstall
+_generateShellCompletionsCalled=
+
+# Whether the postInstall hooks ran, to tell why generateShellCompletions never
+# ran
+_generateShellCompletionsPostInstallRan=
+
+# Succeeds if any of the named attributes is set
+_generateShellCompletionsHasAttrs() {
+  local -a values=()
+  # Failure means an attribute of the wrong type, such as an attribute set,
+  # which is still set, so the error that concatTo prints would only mislead
+  concatTo values "$@" 2>/dev/null || return 0
+  ((${#values[@]}))
+}
+
+# Succeeds if the path, with or without the extension of programs built for the
+# host platform, is an executable file
+_generateShellCompletionsIsExecutable() {
+  local path
+  for path in "$1" "$1$_generateShellCompletionsExecutableExtension"; do
+    if [[ -f "$path" && -x "$path" ]]; then
+      return 0
+    fi
+  done
+  return 1
+}
+
+generateShellCompletions() {
+  # Explicit call next to the attributes would make one of them meaningless
+  if [[ -z "${_generateShellCompletionsAttrsCall-}" && -z "${dontGenerateShellCompletions-}" ]] &&
+    _generateShellCompletionsHasAttrs generateShellCompletions{Args,Env,Program,Cmd,Shells}; then
+    nixErrorLog "generateShellCompletions was called, but generateShellCompletions* attributes are set; use either the attributes or calls"
+    return 1
+  fi
+  _generateShellCompletionsCalled=1
+  # Default splitting, whatever IFS earlier code left behind
+  local IFS=$' \t\n'
+  local program=${NIX_MAIN_PROGRAM-} cmd='' shells='bash fish zsh'
+  local -a envs=()
+  while (($#)); do
+    case "$1" in
+    --program=* | --cmd=* | --shells=* | --env=*)
+      set -- "${1%%=*}" "${1#*=}" "${@:2}"
+      continue
+      ;;
+    --program | --cmd | --shells | --env)
+      if [[ -z "${2-}" ]]; then
+        nixErrorLog "$1 expects an argument"
+        return 1
+      fi
+      case "$1" in
+      --program) program=$2 ;;
+      --cmd) cmd=$2 ;;
+      --shells) shells=$2 ;;
+      --env) envs+=("$2") ;;
+      esac
+      shift 2
+      ;;
+    --)
+      shift
+      break
+      ;;
+    -*)
+      nixErrorLog "unknown option $1; pass the arguments of the program after --"
+      return 1
+      ;;
+    *)
+      break
+      ;;
+    esac
+  done
+  local -a args=("$@")
+
+  local -a shellList=()
+  concatTo shellList shells
+  if ((${#shellList[@]} == 0)); then
+    nixErrorLog "--shells needs at least one shell"
+    return 1
+  fi
+  # Not named shell, because stdenv exports shell, and a local of that name
+  # would replace its value in the environment of the program
+  local shellName
+  local -A seenShells=()
+  for shellName in "${shellList[@]}"; do
+    case "$shellName" in
+    bash | fish | nushell | zsh) ;;
+    *)
+      nixErrorLog "unsupported shell $shellName; expected bash, fish, nushell or zsh"
+      return 1
+      ;;
+    esac
+    if [[ -n "${seenShells[$shellName]-}" ]]; then
+      nixErrorLog "shell $shellName is listed more than once"
+      return 1
+    fi
+    seenShells[$shellName]=1
+  done
+
+  local env
+  for env in "${envs[@]}"; do
+    if [[ ! "$env" =~ ^[A-Za-z_][A-Za-z0-9_]*= ]]; then
+      nixErrorLog "--env expects <name>=<value>, got $env"
+      return 1
+    fi
+  done
+
+  if ((${#shellList[@]} > 1)) && [[ "${args[*]} ${envs[*]}" != *"{shell}"* ]]; then
+    nixErrorLog "neither the arguments nor the --env values contain {shell}, so every shell would get the same script"
+    return 1
+  fi
+
+  if [[ -z "$program" ]]; then
+    if [[ -n "${_generateShellCompletionsAttrsCall-}" ]]; then
+      nixErrorLog "no program to run; set meta.mainProgram or generateShellCompletionsProgram"
+    else
+      nixErrorLog "no program to run; set meta.mainProgram or pass --program"
+    fi
+    return 1
+  fi
+  local binDir=${!outputBin:?}/bin
+  if [[ "$program" != */* ]]; then
+    program=$binDir/$program
+  fi
+  if ! _generateShellCompletionsIsExecutable "$program"; then
+    nixErrorLog "$program does not exist or is not executable"
+    return 1
+  fi
+
+  cmd=${cmd:-${program##*/}}
+  if [[ "$cmd" == */* ]]; then
+    nixErrorLog "--cmd expects a command name, not a path, got $cmd"
+    return 1
+  fi
+  if ! _generateShellCompletionsIsExecutable "$binDir/$cmd"; then
+    local advice='pass that name with --cmd'
+    if [[ -n "${_generateShellCompletionsAttrsCall-}" ]]; then
+      advice='set generateShellCompletionsCmd to that name'
+    fi
+    nixErrorLog "no executable named $cmd in $binDir; bash and fish load completions by command name, so $advice"
+    return 1
+  fi
+
+  if [[ "$_generateShellCompletionsCanExecute" != true ]]; then
+    nixLog "not generating $cmd completions, because the build platform cannot execute the programs of the package"
+    return 0
+  fi
+
+  local tmp script invocation status previous
+  local -a shellArgs shellEnvs generated=()
+  tmp=$(mktemp -d)
+  for shellName in "${shellList[@]}"; do
+    script=$tmp/$shellName
+    shellArgs=("${args[@]//"{shell}"/$shellName}")
+    shellEnvs=("${envs[@]//"{shell}"/$shellName}")
+    # Command line for the log, with the variables in front
+    printf -v invocation '%q ' "${shellEnvs[@]}" "$program" "${shellArgs[@]}"
+    invocation=${invocation% }
+    nixInfoLog "running $invocation"
+    # Expand the command and the variables before exporting any of them, so
+    # that a variable named like a local of this function, such as program or
+    # cmd, cannot change the command or the other variables.
+    if ! (
+      set -- "$program" "${shellArgs[@]}"
+      if ((${#shellEnvs[@]})); then
+        export "${shellEnvs[@]}"
+      fi
+      exec -- "$@"
+    ) </dev/null >"$script"; then
+      nixErrorLog "generating $shellName completions failed: $invocation"
+      return 1
+    fi
+    if [[ ! -s "$script" ]]; then
+      nixErrorLog "generating $shellName completions printed nothing: $invocation"
+      return 1
+    fi
+    # Scripts for fish and nushell never fit another shell, so a copy of another
+    # shell's script means that the program ignored {shell}.  Bash and zsh may
+    # share one, as with argcomplete.
+    for previous in "${generated[@]}"; do
+      if [[ "$shellName" == @(fish|nushell) || "$previous" == @(fish|nushell) ]] &&
+        cmp -s "$tmp/$previous" "$script"; then
+        nixErrorLog "generating $shellName completions printed the same script as for $previous, so the program ignores {shell}: $invocation"
+        return 1
+      fi
+    done
+    generated+=("$shellName")
+    # Not in a condition, so that errexit still applies inside
+    # installShellCompletion, which does not check whether install succeeds.
+    # Without errexit, as when the caller tests the result, the status is passed
+    # on below.
+    installShellCompletion --cmd "$cmd" "--$shellName" "$script"
+    status=$?
+    if ((status)); then
+      return "$status"
+    fi
+  done
+  rm -rf "$tmp"
+}
+
+# Calls generateShellCompletions with the generateShellCompletions* attributes
+# of the derivation, if they are set
+_generateShellCompletionsFromAttrs() {
+  _generateShellCompletionsPostInstallRan=1
+  # Default splitting, whatever IFS earlier code left behind
+  local IFS=$' \t\n'
+  local -a args=() envs=() shells=() options=()
+  concatTo args generateShellCompletionsArgs
+  concatTo envs generateShellCompletionsEnv
+  if ((${#args[@]} + ${#envs[@]} == 0)); then
+    return 0
+  fi
+  concatTo shells generateShellCompletionsShells
+  if [[ -n "${generateShellCompletionsProgram-}" ]]; then
+    options+=(--program "$generateShellCompletionsProgram")
+  fi
+  if [[ -n "${generateShellCompletionsCmd-}" ]]; then
+    options+=(--cmd "$generateShellCompletionsCmd")
+  fi
+  if ((${#shells[@]})); then
+    options+=(--shells "${shells[*]}")
+  fi
+  options+=("${envs[@]/#/--env=}")
+  local _generateShellCompletionsAttrsCall=1
+  generateShellCompletions "${options[@]}" -- "${args[@]}"
+}
+
+# Fails the build when the hook was added but generateShellCompletions never
+# ran, for example because the attributes are missing
+_generateShellCompletionsCheckCalled() {
+  if [[ -n "$_generateShellCompletionsCalled" ]]; then
+    return 0
+  fi
+  # Both the attributes and calls in postInstall need runHook postInstall
+  if [[ -z "$_generateShellCompletionsPostInstallRan" ]]; then
+    nixErrorLog "generateShellCompletions never ran, and neither did postInstall; make sure that installPhase runs runHook postInstall"
+  elif _generateShellCompletionsHasAttrs generateShellCompletions{Program,Cmd,Shells}; then
+    nixErrorLog "generateShellCompletions never ran, because neither generateShellCompletionsArgs nor generateShellCompletionsEnv is set; for a program that takes neither, drop the other attributes and call generateShellCompletions"
+  else
+    nixErrorLog "generateShellCompletions never ran; set generateShellCompletionsArgs or generateShellCompletionsEnv, call generateShellCompletions outside a subshell, or set dontGenerateShellCompletions"
+  fi
+  return 1
+}
+
+if [[ -z "${dontGenerateShellCompletions-}" ]]; then
+  postInstallHooks+=(_generateShellCompletionsFromAttrs)
+  postFixupHooks+=(_generateShellCompletionsCheckCalled)
+fi
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/attrs-env.nix b/pkgs/by-name/ge/generateShellCompletions/tests/attrs-env.nix
new file mode 100644
index 000000000000..4ec830db2be9
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/attrs-env.nix
@@ -0,0 +1,39 @@
+{
+  stdenvNoCC,
+  generateShellCompletions,
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "generate-shell-completions-test-attrs-env";
+  __structuredAttrs = false;
+  dontUnpack = true;
+  nativeBuildInputs = [ generateShellCompletions ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "foo $# $* COMPLETE=$COMPLETE"' > $out/bin/foo
+    chmod +x $out/bin/foo
+    runHook postInstall
+  '';
+
+  # Lists also work without structured attributes, as long as no item contains
+  # a space
+  generateShellCompletionsArgs = [
+    "completion"
+    "--shell={shell}"
+  ];
+  generateShellCompletionsEnv = [ "COMPLETE={shell}" ];
+  generateShellCompletionsShells = [
+    "bash"
+    "zsh"
+  ];
+
+  postFixup = ''
+    cmp <(echo "foo 2 completion --shell=bash COMPLETE=bash") $out/share/bash-completion/completions/foo.bash
+    cmp <(echo "foo 2 completion --shell=zsh COMPLETE=zsh") $out/share/zsh/site-functions/_foo
+    [[ ! -e $out/share/fish ]]
+  '';
+
+  meta.mainProgram = "foo";
+}
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/attrs-program-path.nix b/pkgs/by-name/ge/generateShellCompletions/tests/attrs-program-path.nix
new file mode 100644
index 000000000000..95dd8e9d4ab6
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/attrs-program-path.nix
@@ -0,0 +1,36 @@
+{
+  stdenvNoCC,
+  generateShellCompletions,
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "generate-shell-completions-test-attrs-program-path";
+  __structuredAttrs = true;
+  dontUnpack = true;
+  nativeBuildInputs = [ generateShellCompletions ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    printf '#!%s\n' ${stdenvNoCC.shell} > $out/bin/foo
+    chmod +x $out/bin/foo
+    runHook postInstall
+  '';
+
+  # Generator that only exists after postInstall, given as a path in the
+  # package with placeholder
+  postInstall = ''
+    mkdir -p $out/libexec
+    printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "gen $*"' > $out/libexec/gen
+    chmod +x $out/libexec/gen
+  '';
+  generateShellCompletionsArgs = [ "{shell}" ];
+  generateShellCompletionsProgram = "${placeholder "out"}/libexec/gen";
+  generateShellCompletionsCmd = "foo";
+
+  postFixup = ''
+    cmp <(echo "gen bash") $out/share/bash-completion/completions/foo.bash
+    cmp <(echo "gen fish") $out/share/fish/vendor_completions.d/foo.fish
+    cmp <(echo "gen zsh") $out/share/zsh/site-functions/_foo
+  '';
+}
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/attrs.nix b/pkgs/by-name/ge/generateShellCompletions/tests/attrs.nix
new file mode 100644
index 000000000000..7c5d66815a8a
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/attrs.nix
@@ -0,0 +1,40 @@
+{
+  stdenvNoCC,
+  generateShellCompletions,
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "generate-shell-completions-test-attrs";
+  __structuredAttrs = true;
+  dontUnpack = true;
+  nativeBuildInputs = [ generateShellCompletions ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "gen $# $*"' > $out/bin/gen
+    printf '#!%s\n' ${stdenvNoCC.shell} > $out/bin/foo
+    chmod +x $out/bin/gen $out/bin/foo
+    runHook postInstall
+  '';
+
+  # Passed to generateShellCompletions after postInstall, with structured
+  # attributes keeping the item that contains a space as one argument
+  generateShellCompletionsArgs = [
+    "completion"
+    "--shell={shell}"
+    "two words"
+  ];
+  generateShellCompletionsProgram = "gen";
+  generateShellCompletionsCmd = "foo";
+  generateShellCompletionsShells = [
+    "bash"
+    "nushell"
+  ];
+
+  postFixup = ''
+    cmp <(echo "gen 3 completion --shell=bash two words") $out/share/bash-completion/completions/foo.bash
+    cmp <(echo "gen 3 completion --shell=nushell two words") $out/share/nushell/vendor/autoload/foo.nu
+    [[ ! -e $out/share/fish && ! -e $out/share/zsh ]]
+  '';
+}
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/basic.nix b/pkgs/by-name/ge/generateShellCompletions/tests/basic.nix
new file mode 100644
index 000000000000..1e90be5cdfd5
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/basic.nix
@@ -0,0 +1,30 @@
+{
+  stdenvNoCC,
+  generateShellCompletions,
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "generate-shell-completions-test-basic";
+  __structuredAttrs = true;
+  dontUnpack = true;
+  nativeBuildInputs = [ generateShellCompletions ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "foo $*"' > $out/bin/foo
+    chmod +x $out/bin/foo
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    generateShellCompletions -- completion {shell}
+
+    cmp <(echo "foo completion bash") $out/share/bash-completion/completions/foo.bash
+    cmp <(echo "foo completion fish") $out/share/fish/vendor_completions.d/foo.fish
+    cmp <(echo "foo completion zsh") $out/share/zsh/site-functions/_foo
+    [[ ! -e $out/share/nushell ]]
+  '';
+
+  meta.mainProgram = "foo";
+}
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/cross-executable.nix b/pkgs/by-name/ge/generateShellCompletions/tests/cross-executable.nix
new file mode 100644
index 000000000000..f4e7e36e5e79
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/cross-executable.nix
@@ -0,0 +1,38 @@
+{ pkgsStatic }:
+
+# Packages of pkgsStatic are built for a host platform other than the build
+# platform, but the build platform can execute their programs, so the hook must
+# run the program and install the completions.
+pkgsStatic.callPackage (
+  {
+    stdenvNoCC,
+    generateShellCompletions,
+  }:
+  stdenvNoCC.mkDerivation {
+    name = "generate-shell-completions-test-cross-executable";
+    __structuredAttrs = true;
+    dontUnpack = true;
+    nativeBuildInputs = [ generateShellCompletions ];
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/bin
+      printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "foo $*"' > $out/bin/foo
+      chmod +x $out/bin/foo
+      runHook postInstall
+    '';
+
+    generateShellCompletionsArgs = [
+      "completion"
+      "{shell}"
+    ];
+
+    postFixup = ''
+      cmp <(echo "foo completion bash") $out/share/bash-completion/completions/foo.bash
+      cmp <(echo "foo completion fish") $out/share/fish/vendor_completions.d/foo.fish
+      cmp <(echo "foo completion zsh") $out/share/zsh/site-functions/_foo
+    '';
+
+    meta.mainProgram = "foo";
+  }
+) { }
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/cross-windows.nix b/pkgs/by-name/ge/generateShellCompletions/tests/cross-windows.nix
new file mode 100644
index 000000000000..bec4d22b552d
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/cross-windows.nix
@@ -0,0 +1,35 @@
+{ pkgsCross }:
+
+# Programs for Windows end in .exe, which meta.mainProgram leaves out, so the
+# hook must accept the program and the command with the extension
+pkgsCross.mingwW64.callPackage (
+  {
+    stdenvNoCC,
+    generateShellCompletions,
+  }:
+  stdenvNoCC.mkDerivation {
+    name = "generate-shell-completions-test-cross-windows";
+    __structuredAttrs = true;
+    dontUnpack = true;
+    nativeBuildInputs = [ generateShellCompletions ];
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/bin
+      printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo foo' > $out/bin/foo.exe
+      chmod +x $out/bin/foo.exe
+      runHook postInstall
+    '';
+
+    generateShellCompletionsArgs = [
+      "completion"
+      "{shell}"
+    ];
+
+    postFixup = ''
+      [[ ! -e $out/share ]]
+    '';
+
+    meta.mainProgram = "foo";
+  }
+) { }
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/cross.nix b/pkgs/by-name/ge/generateShellCompletions/tests/cross.nix
new file mode 100644
index 000000000000..8eba4024a3c8
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/cross.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  pkgsCross,
+}:
+
+let
+  # Host platform whose programs the build platform cannot execute
+  pkgsHost =
+    if stdenv.buildPlatform.isRiscV64 then pkgsCross.aarch64-multiplatform else pkgsCross.riscv64;
+in
+
+# Packages receive the hook through callPackage, which splices in the variant
+# that runs on the build platform.  That variant cannot execute the programs of
+# the package, so the hook must check its arguments and then skip.
+pkgsHost.callPackage (
+  {
+    stdenvNoCC,
+    generateShellCompletions,
+  }:
+  stdenvNoCC.mkDerivation {
+    name = "generate-shell-completions-test-cross";
+    __structuredAttrs = true;
+    dontUnpack = true;
+    nativeBuildInputs = [ generateShellCompletions ];
+
+    # Program for the build platform, so that running it by mistake leaves a
+    # marker instead of failing with an exec format error
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/bin
+      printf '#!%s\n%s\n' ${stdenvNoCC.shell} "touch $out/ran; echo foo" > $out/bin/foo
+      chmod +x $out/bin/foo
+      runHook postInstall
+    '';
+
+    # Call with the attributes, which also satisfies the check that the hook
+    # ran
+    generateShellCompletionsArgs = [
+      "completion"
+      "{shell}"
+    ];
+
+    postFixup = ''
+      if [[ -e $out/ran || -e $out/share ]]; then
+        echo "generateShellCompletions ran the program in a cross build"
+        exit 1
+      fi
+    '';
+
+    meta.mainProgram = "foo";
+  }
+) { }
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/dont-unused.nix b/pkgs/by-name/ge/generateShellCompletions/tests/dont-unused.nix
new file mode 100644
index 000000000000..9aecdb6e7ce3
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/dont-unused.nix
@@ -0,0 +1,28 @@
+{
+  stdenvNoCC,
+  generateShellCompletions,
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "generate-shell-completions-test-dont-unused";
+  __structuredAttrs = true;
+  dontUnpack = true;
+  nativeBuildInputs = [ generateShellCompletions ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "foo $*"' > $out/bin/foo
+    chmod +x $out/bin/foo
+    runHook postInstall
+  '';
+
+  # No check that the hook ran, so the build passes without any call
+  dontGenerateShellCompletions = true;
+
+  postFixup = ''
+    [[ ! -e $out/share ]]
+  '';
+
+  meta.mainProgram = "foo";
+}
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/dont.nix b/pkgs/by-name/ge/generateShellCompletions/tests/dont.nix
new file mode 100644
index 000000000000..c08efb2cfaf2
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/dont.nix
@@ -0,0 +1,37 @@
+{
+  stdenvNoCC,
+  generateShellCompletions,
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "generate-shell-completions-test-dont";
+  __structuredAttrs = true;
+  dontUnpack = true;
+  nativeBuildInputs = [ generateShellCompletions ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "foo $*"' > $out/bin/foo
+    chmod +x $out/bin/foo
+    runHook postInstall
+  '';
+
+  # No call after postInstall and no check that the hook ran, so an explicit
+  # call may stand next to the attributes
+  dontGenerateShellCompletions = true;
+  generateShellCompletionsArgs = [
+    "completion"
+    "{shell}"
+  ];
+  postInstall = ''
+    generateShellCompletions --shells bash -- explicit
+  '';
+
+  postFixup = ''
+    cmp <(echo "foo explicit") $out/share/bash-completion/completions/foo.bash
+    [[ ! -e $out/share/fish && ! -e $out/share/zsh ]]
+  '';
+
+  meta.mainProgram = "foo";
+}
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/env.nix b/pkgs/by-name/ge/generateShellCompletions/tests/env.nix
new file mode 100644
index 000000000000..72c768cf0ee3
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/env.nix
@@ -0,0 +1,34 @@
+{
+  stdenvNoCC,
+  generateShellCompletions,
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "generate-shell-completions-test-env";
+  __structuredAttrs = true;
+  dontUnpack = true;
+  nativeBuildInputs = [ generateShellCompletions ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "foo $* COMPLETE=$COMPLETE MODE=$MODE shell=$shell"' > $out/bin/foo
+    chmod +x $out/bin/foo
+    runHook postInstall
+  '';
+
+  # Variables named like locals of the hook change neither the command nor the
+  # other variables, and the program sees the shell variable of the build
+  postInstall = ''
+    generateShellCompletions --env shellName=other --env program=missing --env COMPLETE={shell} --env MODE={shell}_source
+
+    cmp <(echo "foo  COMPLETE=bash MODE=bash_source shell=$shell") $out/share/bash-completion/completions/foo.bash
+    cmp <(echo "foo  COMPLETE=fish MODE=fish_source shell=$shell") $out/share/fish/vendor_completions.d/foo.fish
+    cmp <(echo "foo  COMPLETE=zsh MODE=zsh_source shell=$shell") $out/share/zsh/site-functions/_foo
+
+    # Variables only reach the program
+    [[ -z "''${COMPLETE-}" && -z "''${MODE-}" ]]
+  '';
+
+  meta.mainProgram = "foo";
+}
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/failures.nix b/pkgs/by-name/ge/generateShellCompletions/tests/failures.nix
new file mode 100644
index 000000000000..47425e0e02b0
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/failures.nix
@@ -0,0 +1,240 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  pkgsCross,
+  linkFarmFromDrvs,
+  testers,
+  generateShellCompletions,
+}:
+
+let
+  # Host platform whose programs the build platform cannot execute
+  pkgsHost =
+    if stdenv.buildPlatform.isRiscV64 then pkgsCross.aarch64-multiplatform else pkgsCross.riscv64;
+
+  # Builds a package named after the case whose postInstall runs the given
+  # commands, and expects the build to exit with status 1 and the given message
+  # in its log.  With cross, the package is built for a host platform whose
+  # programs the build platform cannot execute.
+  expectFailure =
+    name:
+    {
+      message,
+      postInstall ? "",
+      program ? ''echo "foo $*"'',
+      attrs ? { },
+      cross ? false,
+    }:
+    testers.testBuildFailure' {
+      drv = (if cross then pkgsHost.callPackage else callPackage) (
+        { stdenvNoCC, generateShellCompletions }:
+        stdenvNoCC.mkDerivation (
+          {
+            name = "generate-shell-completions-test-failure-${name}";
+            __structuredAttrs = true;
+            dontUnpack = true;
+            nativeBuildInputs = [ generateShellCompletions ];
+            installPhase = ''
+              runHook preInstall
+              mkdir -p $out/bin
+              printf '#!%s\n%s\n' ${stdenvNoCC.shell} ${lib.escapeShellArg program} > $out/bin/foo
+              chmod +x $out/bin/foo
+              runHook postInstall
+            '';
+            inherit postInstall;
+            meta.mainProgram = "foo";
+          }
+          // attrs
+        )
+      ) { };
+      expectedBuilderLogEntries = [ message ];
+    };
+
+  cases = lib.mapAttrs expectFailure {
+    exit-status = {
+      message = "generating bash completions failed";
+      program = ''echo "foo $*"; exit 1'';
+      postInstall = "generateShellCompletions -- completion {shell}";
+    };
+    same-script = {
+      message = "generating fish completions printed the same script as for bash";
+      program = "echo foo";
+      postInstall = "generateShellCompletions -- completion {shell}";
+    };
+    # Fish first, so that the script for fish is the earlier one of the pair
+    same-script-after-fish = {
+      message = "generating zsh completions printed the same script as for fish";
+      program = "echo foo";
+      postInstall = "generateShellCompletions --shells 'fish zsh' -- completion {shell}";
+    };
+    duplicate-shell = {
+      message = "shell bash is listed more than once";
+      postInstall = "generateShellCompletions --shells 'bash bash' -- completion {shell}";
+    };
+    empty-output = {
+      message = "generating bash completions printed nothing";
+      program = "true";
+      postInstall = "generateShellCompletions -- completion {shell}";
+    };
+    wrong-cmd = {
+      message = "no executable named metal";
+      postInstall = "generateShellCompletions --cmd metal -- completion {shell}";
+    };
+    cmd-path = {
+      message = "--cmd expects a command name";
+      postInstall = "generateShellCompletions --cmd bin/foo -- completion {shell}";
+    };
+    cross-wrong-cmd = {
+      message = "no executable named metal";
+      postInstall = "generateShellCompletions --cmd metal -- completion {shell}";
+      cross = true;
+    };
+    cross-missing-placeholder = {
+      message = "contain {shell}";
+      postInstall = "generateShellCompletions -- completion bash";
+      cross = true;
+    };
+    missing-placeholder = {
+      message = "contain {shell}";
+      postInstall = "generateShellCompletions -- completion bash";
+    };
+    unknown-option = {
+      message = "unknown option --completions";
+      postInstall = "generateShellCompletions --completions {shell}";
+    };
+    unsupported-shell = {
+      message = "unsupported shell powershell";
+      postInstall = "generateShellCompletions --shells 'bash powershell' -- completion {shell}";
+    };
+    missing-option-argument = {
+      message = "--cmd expects an argument";
+      postInstall = "generateShellCompletions --cmd";
+    };
+    empty-option-argument = {
+      message = "--cmd expects an argument";
+      postInstall = "generateShellCompletions --cmd '' -- completion {shell}";
+    };
+    program-missing = {
+      message = "does not exist or is not executable";
+      postInstall = "generateShellCompletions --program metal -- completion {shell}";
+    };
+    program-not-executable = {
+      message = "does not exist or is not executable";
+      postInstall = ''
+        touch $out/bin/metal
+        generateShellCompletions --program metal -- completion {shell}
+      '';
+    };
+    bad-env = {
+      message = "--env expects <name>=<value>";
+      postInstall = "generateShellCompletions --env COMPLETE -- completion {shell}";
+    };
+    missing-program = {
+      message = "set meta.mainProgram or pass --program";
+      postInstall = "generateShellCompletions -- completion {shell}";
+      attrs.meta = { };
+    };
+    attrs-missing-program = {
+      message = "set meta.mainProgram or generateShellCompletionsProgram";
+      attrs = {
+        generateShellCompletionsArgs = [
+          "completion"
+          "{shell}"
+        ];
+        meta = { };
+      };
+    };
+    never-ran = {
+      message = "call generateShellCompletions outside a subshell, or set dontGenerateShellCompletions";
+    };
+    attrs-and-call = {
+      message = "use either the attributes or calls";
+      postInstall = "generateShellCompletions -- completion {shell}";
+      attrs.generateShellCompletionsArgs = [
+        "completion"
+        "{shell}"
+      ];
+    };
+    shells-attr-and-call = {
+      message = "use either the attributes or calls";
+      postInstall = "generateShellCompletions -- completion {shell}";
+      attrs.generateShellCompletionsShells = [ "bash" ];
+    };
+    attribute-set-attr-and-call = {
+      message = "use either the attributes or calls";
+      postInstall = "generateShellCompletions -- completion {shell}";
+      # Attribute set instead of a list, which still counts as set
+      attrs.generateShellCompletionsShells.bash = true;
+    };
+    attrs-and-later-call = {
+      message = "use either the attributes or calls";
+      attrs = {
+        generateShellCompletionsArgs = [
+          "completion"
+          "{shell}"
+        ];
+        postFixup = "generateShellCompletions --shells bash -- other";
+      };
+    };
+    attrs-without-post-install = {
+      message = "make sure that installPhase runs runHook postInstall";
+      attrs = {
+        generateShellCompletionsArgs = [
+          "completion"
+          "{shell}"
+        ];
+        # No runHook postInstall, so the attributes are never used
+        installPhase = "mkdir -p $out";
+      };
+    };
+    call-without-post-install = {
+      message = "make sure that installPhase runs runHook postInstall";
+      postInstall = "generateShellCompletions -- completion {shell}";
+      # No runHook postInstall, so the call in postInstall never runs
+      attrs.installPhase = "mkdir -p $out";
+    };
+    attrs-program-path-without-cmd = {
+      message = "so set generateShellCompletionsCmd to that name";
+      postInstall = ''
+        mkdir -p $out/libexec
+        cp $out/bin/foo $out/libexec/gen
+      '';
+      attrs = {
+        generateShellCompletionsArgs = [ "{shell}" ];
+        generateShellCompletionsProgram = "${placeholder "out"}/libexec/gen";
+      };
+    };
+    install-failure = {
+      message = "cannot overwrite directory";
+      # Non-empty directory where the bash completion goes, which passes the
+      # size check of installShellCompletion, so only errexit catches the
+      # failing install
+      postInstall = "mkdir -p $out/share/bash-completion/completions/foo.bash/x";
+      attrs.generateShellCompletionsArgs = [
+        "completion"
+        "{shell}"
+      ];
+    };
+    only-other-attrs = {
+      message = "neither generateShellCompletionsArgs nor generateShellCompletionsEnv is set";
+      attrs.generateShellCompletionsShells = [ "bash" ];
+    };
+    attrs-missing-placeholder = {
+      message = "contain {shell}";
+      attrs.generateShellCompletionsArgs = [
+        "completion"
+        "bash"
+      ];
+    };
+    build-inputs = {
+      message = "must be in nativeBuildInputs";
+      postInstall = "generateShellCompletions -- completion {shell}";
+      attrs = {
+        nativeBuildInputs = [ ];
+        buildInputs = [ generateShellCompletions ];
+      };
+    };
+  };
+in
+linkFarmFromDrvs "generate-shell-completions-test-failures" (lib.attrValues cases)
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/outputs.nix b/pkgs/by-name/ge/generateShellCompletions/tests/outputs.nix
new file mode 100644
index 000000000000..6b6c30f0be3e
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/outputs.nix
@@ -0,0 +1,35 @@
+{
+  stdenvNoCC,
+  generateShellCompletions,
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "generate-shell-completions-test-outputs";
+  __structuredAttrs = true;
+  outputs = [
+    "out"
+    "bin"
+  ];
+  dontUnpack = true;
+  nativeBuildInputs = [ generateShellCompletions ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $bin/bin $out
+    printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "foo $*"' > $bin/bin/foo
+    chmod +x $bin/bin/foo
+    runHook postInstall
+  '';
+
+  # Program looked up in, and completions installed to, outputBin
+  postInstall = ''
+    generateShellCompletions -- completion {shell}
+
+    cmp <(echo "foo completion bash") $bin/share/bash-completion/completions/foo.bash
+    cmp <(echo "foo completion fish") $bin/share/fish/vendor_completions.d/foo.fish
+    cmp <(echo "foo completion zsh") $bin/share/zsh/site-functions/_foo
+    [[ ! -e $out/share ]]
+  '';
+
+  meta.mainProgram = "foo";
+}
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/post-fixup.nix b/pkgs/by-name/ge/generateShellCompletions/tests/post-fixup.nix
new file mode 100644
index 000000000000..5d000c354dff
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/post-fixup.nix
@@ -0,0 +1,31 @@
+{
+  stdenvNoCC,
+  generateShellCompletions,
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "generate-shell-completions-test-post-fixup";
+  __structuredAttrs = true;
+  dontUnpack = true;
+  nativeBuildInputs = [ generateShellCompletions ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "foo $*"' > $out/bin/foo
+    chmod +x $out/bin/foo
+    runHook postInstall
+  '';
+
+  # Call from postFixup, as the documentation suggests for programs that only
+  # work after fixupPhase, which must run before the check that the hook ran
+  postFixup = ''
+    generateShellCompletions -- completion {shell}
+
+    cmp <(echo "foo completion bash") $out/share/bash-completion/completions/foo.bash
+    cmp <(echo "foo completion fish") $out/share/fish/vendor_completions.d/foo.fish
+    cmp <(echo "foo completion zsh") $out/share/zsh/site-functions/_foo
+  '';
+
+  meta.mainProgram = "foo";
+}
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/program.nix b/pkgs/by-name/ge/generateShellCompletions/tests/program.nix
new file mode 100644
index 000000000000..c0d2b46b32c9
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/program.nix
@@ -0,0 +1,29 @@
+{
+  stdenvNoCC,
+  generateShellCompletions,
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "generate-shell-completions-test-program";
+  __structuredAttrs = true;
+  dontUnpack = true;
+  nativeBuildInputs = [ generateShellCompletions ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "foo $*"' > $out/bin/foo
+    printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "gen $*"' > gen
+    chmod +x $out/bin/foo gen
+    runHook postInstall
+  '';
+
+  # Generator outside $out/bin, so the command name is given
+  postInstall = ''
+    generateShellCompletions --program ./gen --cmd foo -- {shell}
+
+    cmp <(echo "gen bash") $out/share/bash-completion/completions/foo.bash
+    cmp <(echo "gen fish") $out/share/fish/vendor_completions.d/foo.fish
+    cmp <(echo "gen zsh") $out/share/zsh/site-functions/_foo
+  '';
+}
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/shared-script.nix b/pkgs/by-name/ge/generateShellCompletions/tests/shared-script.nix
new file mode 100644
index 000000000000..861d3f8df9cc
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/shared-script.nix
@@ -0,0 +1,28 @@
+{
+  stdenvNoCC,
+  generateShellCompletions,
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "generate-shell-completions-test-shared-script";
+  __structuredAttrs = true;
+  dontUnpack = true;
+  nativeBuildInputs = [ generateShellCompletions ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "#compdef foo"' > $out/bin/foo
+    chmod +x $out/bin/foo
+    runHook postInstall
+  '';
+
+  # Bash and zsh may get the same script, as argcomplete prints for both
+  postInstall = ''
+    generateShellCompletions --shells "bash zsh" -- --shell {shell}
+
+    cmp $out/share/bash-completion/completions/foo.bash $out/share/zsh/site-functions/_foo
+  '';
+
+  meta.mainProgram = "foo";
+}
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/shells.nix b/pkgs/by-name/ge/generateShellCompletions/tests/shells.nix
new file mode 100644
index 000000000000..b3f4ab061163
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/shells.nix
@@ -0,0 +1,31 @@
+{
+  stdenvNoCC,
+  generateShellCompletions,
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "generate-shell-completions-test-shells";
+  __structuredAttrs = true;
+  dontUnpack = true;
+  nativeBuildInputs = [ generateShellCompletions ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "foo $*"' > $out/bin/foo
+    chmod +x $out/bin/foo
+    runHook postInstall
+  '';
+
+  # Shells separated by a newline as well as by spaces
+  postInstall = ''
+    generateShellCompletions --shells "bash
+      nushell" -- --completions={shell}
+
+    cmp <(echo "foo --completions=bash") $out/share/bash-completion/completions/foo.bash
+    cmp <(echo "foo --completions=nushell") $out/share/nushell/vendor/autoload/foo.nu
+    [[ ! -e $out/share/fish && ! -e $out/share/zsh ]]
+  '';
+
+  meta.mainProgram = "foo";
+}
diff --git a/pkgs/by-name/ge/generateShellCompletions/tests/unstructured-attrs.nix b/pkgs/by-name/ge/generateShellCompletions/tests/unstructured-attrs.nix
new file mode 100644
index 000000000000..60f4423d92e7
--- /dev/null
+++ b/pkgs/by-name/ge/generateShellCompletions/tests/unstructured-attrs.nix
@@ -0,0 +1,29 @@
+{
+  stdenvNoCC,
+  generateShellCompletions,
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "generate-shell-completions-test-unstructured-attrs";
+  __structuredAttrs = false;
+  dontUnpack = true;
+  nativeBuildInputs = [ generateShellCompletions ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    printf '#!%s\n%s\n' ${stdenvNoCC.shell} 'echo "foo $*"' > $out/bin/foo
+    chmod +x $out/bin/foo
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    generateShellCompletions --shells="bash zsh" -- completions --shell {shell}
+
+    cmp <(echo "foo completions --shell bash") $out/share/bash-completion/completions/foo.bash
+    cmp <(echo "foo completions --shell zsh") $out/share/zsh/site-functions/_foo
+    [[ ! -e $out/share/fish ]]
+  '';
+
+  meta.mainProgram = "foo";
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index b44d86db0dc8..fd6870578dd2 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -162,6 +162,8 @@ in
   );
   fetchPypiLegacy = recurseIntoAttrs (callPackages ../build-support/fetchpypilegacy/tests.nix { });
 
+  generate-shell-completions = recurseIntoAttrs pkgs.generateShellCompletions.passthru.tests;
+
   install-shell-files = recurseIntoAttrs (callPackage ./install-shell-files { });
 
   checkpointBuildTools = callPackage ./checkpointBuild { };
