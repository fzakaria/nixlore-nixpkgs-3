From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Tue, 25 Feb 2020 21:08:37 +0000
Message-ID: <79975.c591069991@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-591069991
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue arises because in `pkgs/build-support/rust/default.nix` `validateCargoDeps` is checked during `postUnpack`, before the `cargoPatches` are applied.

This would have also happened with `fetchcargo`  and `verifyCargoDeps = true`.

Doing the `validateCargoDeps` check after `postPatch` fixes the issue:
```patch
diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 3fdfc0636f9..e13662eaefc 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -114,7 +114,9 @@ stdenv.mkDerivation (filteredArgs // {
     EOF

     export RUST_LOG=${logLevel}
-  '' + stdenv.lib.optionalString validateCargoDeps ''
+  ''+ (args.postUnpack or "");
+
+  postPatch = (args.postPatch or "") + stdenv.lib.optionalString validateCargoDeps ''
     if ! diff source/Cargo.lock $cargoDepsCopy/Cargo.lock ; then
       echo
       echo "ERROR: cargoSha256 is out of date"
@@ -131,7 +133,7 @@ stdenv.mkDerivation (filteredArgs // {
     fi
   '' + ''
     unset cargoDepsCopy
-  '' + (args.postUnpack or "");
+  '';

   configurePhase = args.configurePhase or ''
     runHook preConfigure
```

Tested with the `rink` crate after removing `legacyCargoFetcher`, but not further.
