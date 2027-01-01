From: "Piyush Raj" <hello@piyushraj.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] readest: allow cef-binary newer than its CEF bindings
Date: Fri, 01 Jan 2027 20:52:39 +0000
Message-ID: <610285.patch.b457bab6c0f0@nixpkgs.nixlore.dev>
In-Reply-To: <610285@nixpkgs.nixlore.dev>
References: <610285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610285/commits/b457bab6c0f08e77ff02520c23e49b07c153d038
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101205239.9zQ15mQLEECAJ2pATwfBxMIuHRYE0cCxBOAsVKw-XzU@z>

---
 pkgs/by-name/re/readest/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 1d762bd15355..f5cc5978009d 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -142,14 +142,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # The Tauri hook enters src-tauri, where discovery finds the Turso plugin.
     export TAURI_FRONTEND_PATH="$PWD"
 
-    # Assert that `cef-dll-sys` and `cef-binary`'s major versions are the same
+    # Older `cef-dll-sys` bindings work with a newer libcef. Refuse bindings
+    # that expect a newer CEF major than `cef-binary` provides
     cefMajor=$(
       grep -A1 '^name = "cef-dll-sys"$' "$cargoDepsLockfile" |
         sed -nE 's/^version = "([0-9]+)\..*/\1/p'
     )
 
-    if [ "$cefMajor" != "${lib.versions.major cef-binary.version}" ]; then
-      echo "readest: Cargo.lock wants CEF major '$cefMajor', but cef-binary is ${cef-binary.version}" >&2
+    if [ "$cefMajor" -gt "${lib.versions.major cef-binary.version}" ]; then
+      echo "readest: Cargo.lock wants CEF major '$cefMajor', but cef-binary is only ${cef-binary.version}" >&2
       exit 1
     fi
 
