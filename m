From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] buildRustPackage: set CARGO_HOME for build artificats
Date: Thu, 25 Jul 2019 12:02:34 +0000
Message-ID: <65369.patch.ab3fff90a6cb@nixpkgs.nixlore.dev>
In-Reply-To: <65369@nixpkgs.nixlore.dev>
References: <65369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65369/commits/ab3fff90a6cb25a95fdd2ea8fe4dbc03eef407b7
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default rust tries to write them to $HOME/.cargo.
This is the case for rust-nightly.
---
 pkgs/build-support/rust/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 762a61b8a579..5bfda86387e5 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -79,6 +79,7 @@ in stdenv.mkDerivation (args // {
 
   configurePhase = args.configurePhase or ''
     runHook preConfigure
+    export CARGO_HOME=$TMPDIR
     mkdir -p .cargo
     cat >> .cargo/config <<'EOF'
     [target."${stdenv.buildPlatform.config}"]
