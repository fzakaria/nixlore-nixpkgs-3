From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stoolap: drop
Date: Wed, 16 Dec 2026 04:30:26 +0000
Message-ID: <603051.patch.ccde0812bf8d@nixpkgs.nixlore.dev>
In-Reply-To: <603051@nixpkgs.nixlore.dev>
References: <603051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603051/commits/ccde0812bf8d61011a559bb697912bf5e09698f1
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stoolap/package.nix | 37 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/st/stoolap/package.nix

diff --git a/pkgs/by-name/st/stoolap/package.nix b/pkgs/by-name/st/stoolap/package.nix
deleted file mode 100644
index bc60b427f6d1..000000000000
--- a/pkgs/by-name/st/stoolap/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  stdenv,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "stoolap";
-  version = "0.4.2";
-
-  src = fetchFromGitHub {
-    owner = "stoolap";
-    repo = "stoolap";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-e+RUEEADHbbVF4wfY3wrOUV+C2EmzhV+kLA+k21StuI=";
-  };
-
-  cargoHash = "sha256-ZZa+F0yQKBNkxZgPsMi6imjfojn2oUIrGKmMfjY4tD8=";
-
-  # `panic = "abort"` in the release profile makes the tests rebuild the lib
-  # with unwind into the same files: https://github.com/rust-lang/cargo/issues/6313
-  checkType = "debug";
-
-  # On aarch64-darwin, dev target needs to set panic strategy to abort
-  # However this must be set while the flag `-Zpanic_abort_tests` is also set,
-  # which could only be done in Rust nightly toolchain.
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  meta = {
-    description = "Modern Embedded SQL Database written in Rust";
-    homepage = "https://stoolap.io/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ VZstless ];
-    mainProgram = "stoolap";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bfc616f2fd8f..085bd9f2ad82 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2728,6 +2728,7 @@ mapAliases {
   steamPackages.steam-fhsenv-small = throw "'steamPackages.steam-fhsenv-small' has been renamed to/replaced by 'steam'"; # Converted to throw 2025-10-27
   steamPackages.steamcmd = throw "'steamPackages.steamcmd' has been renamed to/replaced by 'steamcmd'"; # Converted to throw 2025-10-27
   stilo-themes = throw "'stilo-themes' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
+  stoolap = throw "'stoolap' has been removed due to lack of users.";
   storeBackup = storebackup; # Added 2026-07-05
   StormLib = throw "'StormLib' has been renamed to/replaced by 'stormlib'"; # Converted to throw 2025-10-27
   stract = throw "'stract' has been removed because the upstream project was archived on 2026-04-02"; # Added 2026-07-28
