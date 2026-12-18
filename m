From: "DarkGuibrine" <me@darkgui.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] keyguard: fix hash extraction in update.sh
Date: Fri, 18 Dec 2026 01:56:21 +0000
Message-ID: <604029.patch.e0defe7c046f@nixpkgs.nixlore.dev>
In-Reply-To: <604029@nixpkgs.nixlore.dev>
References: <604029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604029/commits/e0defe7c046fcf218c1799af7372927e350d336a
X-GitHub-Login: DarkGuibrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218015621.VLPwlIpl5385C-uEM5APNTIe4R6NORUqJW3pKlKcf6A@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 pkgs/by-name/ke/keyguard/update.sh | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/update.sh b/pkgs/by-name/ke/keyguard/update.sh
index b7c6bb9a108d..84872c9e8ea1 100755
--- a/pkgs/by-name/ke/keyguard/update.sh
+++ b/pkgs/by-name/ke/keyguard/update.sh
@@ -30,14 +30,18 @@ sed -i 's/tag = "r[0-9]\+\(\.[0-9]\+\)\?";/tag = "'"$latestTag"'";/g' "$ROOT/pac
 # The vendored crates follow Cargo.lock, so their hashes change with the
 # source. An empty hash makes Nix report the correct one.
 refresh-cargo-hash() {
-    local attr=$1 name=$2 found
+    local attr=$1 name=$2 found output
 
     sed -i "s|^  ${name} = \"sha256-[^\"]*\";|  ${name} = \"\";|" "$ROOT/package.nix"
 
-    found=$(nix-build --no-out-link -A "keyguard.passthru.${attr}" 2>&1 \
-        | sed -n 's/^ *got: \(sha256-[^ ]*\)$/\1/p' | tail -n 1) || true
+    output=$(nix-build --no-out-link -A "keyguard.passthru.${attr}" 2>&1) || true
+    # Nix pads "got:" to line up with "specified:", so accept any spacing.
+    found=$(printf '%s\n' "$output" \
+        | sed -e 's/\x1b\[[0-9;]*m//g' \
+        | sed -n 's/^.*got:[[:space:]]*\(sha256-[A-Za-z0-9+/=]*\).*$/\1/p' | tail -n 1) || true
     if [[ -z "$found" ]]; then
         echo "error: could not determine the hash of $attr" >&2
+        printf '%s\n' "$output" >&2
         exit 1
     fi
 
