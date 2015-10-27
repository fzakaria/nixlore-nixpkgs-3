From: "Patrick Mahoney" <pat@polycrystal.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] record-playback: log to separate fd; derive path from checksum
Date: Tue, 27 Oct 2015 19:20:16 +0000
Message-ID: <10652.patch.1fe54dae6ab8@nixpkgs.nixlore.dev>
In-Reply-To: <10652@nixpkgs.nixlore.dev>
References: <10652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10652/commits/1fe54dae6ab8a8ef97782cedb32a90a6103d3b84
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Log to separate file descriptor to avoid affecting stderr of the played
back command.

Derive directory name from a checksum of the arguments, rather than the
arguments themselves.
---
 .../record-playback/record-command            | 21 +++++++++++++++----
 pkgs/build-support/record-playback/setup-hook |  2 ++
 2 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/record-playback/record-command b/pkgs/build-support/record-playback/record-command
index 13e9bca14bb9..03c23f8f5272 100755
--- a/pkgs/build-support/record-playback/record-command
+++ b/pkgs/build-support/record-playback/record-command
@@ -5,19 +5,32 @@ if [ "$1" = "--playback" ]; then
   PLAYBACK=1
 fi
 
+# setup-hook opens a file descriptor directing to stderr so that the
+# played-back stderr is not interfered with
+[ -n "${RECORD_PLAYBACK_LOG_FD:-}" ] || RECORD_PLAYBACK_LOG_FD=2
+
+warn() {
+  { printf "$@"; printf "\n"; } >&$RECORD_PLAYBACK_LOG_FD
+}
+
 cmd="$1"; shift
-shortargs="$(printf %s "$*" | tr -d '[:space:]')"
-dir=".record-playback/$cmd/$shortargs"
+dir=".record-playback/$cmd/$(printf %s "$*" | sha256sum | cut -d' ' -f1)"
 
 if [ -n "$PLAYBACK" ]; then
-  printf "playing back \`%s %s' from %s...\n" "$cmd" "$*" "$dir" >&2
+  if [ ! -d "$dir" ]; then
+    warn "failed to playback \`%s %s': %.28s...: no recorded output found" "$cmd" "$*" "$dir"
+    exit 100
+  fi
+
+  warn "playing back \`%s %s' from %.28s..." "$cmd" "$*" "$dir"
   (exec cat "$dir"/stdout) &
   (exec cat "$dir"/stderr >&2) &
   wait
   exit "$(cat "$dir"/exitval)"
 else
-  printf "recording \`%s %s' in %s...\n" "$cmd" "$*" "$dir" >&2
+  warn "recording \`%s %s' in %.28s..." "$cmd" "$*" "$dir"
   mkdir -p "$dir"
+  printf "%s" "$*" > "$dir"/args
   exitval=0
   "$cmd" "$@" 1>"$dir"/stdout 2>"$dir"/stderr || exitval="$?"
   printf %s "$exitval" >"$dir"/exitval
diff --git a/pkgs/build-support/record-playback/setup-hook b/pkgs/build-support/record-playback/setup-hook
index b0d317d71aee..dbb1e3f6fa6e 100644
--- a/pkgs/build-support/record-playback/setup-hook
+++ b/pkgs/build-support/record-playback/setup-hook
@@ -8,6 +8,8 @@ intercept-commands-for-playback() {
     ln -s @out@/bin/playback-command "$bin/$(basename "$dir")"
   done
 
+  exec {RECORD_PLAYBACK_LOG_FD}>&2
+  export RECORD_PLAYBACK_LOG_FD
   export PATH="$bin${PATH:+:}$PATH"
 }
 
