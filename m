From: "SaltedFishes" <main@saltedfishes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 02:06:44 +0000
Message-ID: <487497.patch.17cc9898e82b@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497/commits/17cc9898e82bb73da07298bbed346c2f64ac5072
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206020644.0tyxosaRXdcK75QCyFFFrFhLIrk1VJMMOdTfWKioXW8@z>

---
 pkgs/by-name/cr/cryptsetup/package.nix     | 9 +++++++++
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
index 3a4692ebbfc1..15ebc8e3c4f4 100644
--- a/pkgs/by-name/cr/cryptsetup/package.nix
+++ b/pkgs/by-name/cr/cryptsetup/package.nix
@@ -12,6 +12,8 @@
   nixosTests,
   libargon2,
   testers,
+  systemd,
+  withSystemdTokens ? !stdenv.hostPlatform.isStatic,
   withInternalArgon2 ? false,
 
   # Programs enabled by default upstream are implicitly enabled unless
@@ -79,6 +81,9 @@ stdenv.mkDerivation (finalAttrs: {
     # though it isn't used.
     "--with-luks2-external-tokens-path=/"
   ]
+  ++ lib.optionals (!stdenv.hostPlatform.isStatic && withSystemdTokens) [
+    "--with-luks2-external-tokens-path=${systemd}/lib/cryptsetup"
+  ]
   ++ (lib.mapAttrsToList (lib.flip lib.enableFeature)) programs;
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals rebuildMan [ asciidoctor ];
@@ -95,6 +100,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  postFixup = lib.optionalString withSystemdTokens ''
+    patchelf --add-rpath ${systemd}/lib/cryptsetup $out/lib/libcryptsetup.so
+  '';
+
   # The test [7] header backup in compat-test fails with a mysterious
   # "out of memory" error, even though tons of memory is available.
   # Issue filed upstream: https://gitlab.com/cryptsetup/cryptsetup/-/issues/763
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 769f3fc14135..54342b798f09 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -360,7 +360,7 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
   ]
   ++ lib.optional withCoredump elfutils
-  ++ lib.optional withCryptsetup cryptsetup
+  ++ lib.optional withCryptsetup (cryptsetup.override { withSystemdTokens = false; })
   ++ lib.optional withKexectools kexec-tools
   ++ lib.optional withKmod kmod
   ++ lib.optional withLibidn2 libidn2
