From: "Juan Benjumea" <benjumeamoreno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trufflehog: only inject --no-update in wrapper when absent
Date: Mon, 21 Dec 2026 13:46:16 +0000
Message-ID: <605546.patch.4edc9e278f65@nixpkgs.nixlore.dev>
In-Reply-To: <605546@nixpkgs.nixlore.dev>
References: <605546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605546/commits/4edc9e278f653c8464770f6dece501e2244abff9
X-GitHub-Login: huaxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #597907.

Wrapping trufflehog with `--add-flags --no-update` breaks callers that
explicitly pass `--no-update`, because kingpin rejects repeated boolean
flags (`flag 'no-update' cannot be repeated`).

Keep the `makeWrapper` wrapper, but check `"$@"` (before `--`) and only
prepend `--no-update` when neither `--no-update` nor `--no-no-update` is
already present. Also add `postInstallCheck` coverage for default,
trailing, and leading `--no-update` invocations.
---
 pkgs/by-name/tr/trufflehog/package.nix | 37 +++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trufflehog/package.nix b/pkgs/by-name/tr/trufflehog/package.nix
index b0240d43b28e..0b61239eabac 100644
--- a/pkgs/by-name/tr/trufflehog/package.nix
+++ b/pkgs/by-name/tr/trufflehog/package.nix
@@ -37,11 +37,46 @@ buildGoModule (finalAttrs: {
   postInstall = ''
     rm $out/bin/{generate,snifftest}
 
-    wrapProgram $out/bin/trufflehog --add-flags --no-update
+    wrapProgram $out/bin/trufflehog \
+      --run '
+        has_no_update=0
+        for arg in "$@"; do
+          case "$arg" in
+            --) break ;;
+            --no-update|--no-no-update) has_no_update=1; break ;;
+          esac
+        done
+        if (( ! has_no_update )); then
+          set -- --no-update "$@"
+        fi
+      '
   '';
 
   doInstallCheck = true;
 
+  postInstallCheck = ''
+    checkDir="$(mktemp -d)"
+    printf 'benign fixture\n' > "$checkDir/fixture.txt"
+    scanFixture() {
+      local tmpdir="$checkDir/tmp"
+      local stderr="$checkDir/stderr"
+      rm -rf "$tmpdir"
+      mkdir -p "$tmpdir"
+      TMPDIR="$tmpdir" "$out/bin/trufflehog" "$@" 2>"$stderr"
+      if grep -q '\[updater parent\]' "$stderr"; then
+        cat "$stderr" >&2
+        exit 1
+      fi
+      if [ -n "$(find "$tmpdir" -maxdepth 1 -name 'overseer-*' -print -quit)" ]; then
+        ls -la "$tmpdir" >&2
+        exit 1
+      fi
+    }
+    scanFixture filesystem "$checkDir/fixture.txt" --no-verification --fail-on-scan-errors
+    scanFixture filesystem "$checkDir/fixture.txt" --no-verification --fail-on-scan-errors --no-update
+    scanFixture --no-update filesystem "$checkDir/fixture.txt" --no-verification --fail-on-scan-errors
+  '';
+
   meta = {
     description = "Find credentials all over the place";
     homepage = "https://github.com/trufflesecurity/trufflehog";
