From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosh: fix build
Date: Sat, 26 Dec 2026 08:57:30 +0000
Message-ID: <607554.patch.acb3af7edf53@nixpkgs.nixlore.dev>
In-Reply-To: <607554@nixpkgs.nixlore.dev>
References: <607554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607554/commits/acb3af7edf53f929207af4c0d0a06692b416329d
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest Rust bump has a breaking change in a dependency. The bug was
emailed to upstream & hopefully is as simple as bumping the dependency.

Assisted-by: Big Pickle
---
 pkgs/by-name/co/cosh/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
index 105137693750..6cf000f96694 100644
--- a/pkgs/by-name/co/cosh/package.nix
+++ b/pkgs/by-name/co/cosh/package.nix
@@ -43,7 +43,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace lib/ssh-agent.ch \
       --replace-fail "/usr/bin/ssh-add" "${lib.getBin openssh}/bin/ssh-add" \
       --replace-fail "/usr/bin/ssh-agent" "${lib.getBin openssh}/bin/ssh-agent"
-  '';
+  ''
+  +
+    # sqlx-core 0.5.13 relies on never-type fallback to `()` for discarded
+    # `recv_expect` results. rustc ≥ 1.100 falls back to `!`, which doesn’t
+    # implement Decode (rust-lang/rust#148922). Pin `()` explicitly in the
+    # vendored crate so Cargo.lock/cargoHash stay untouched.
+    #
+    # This issue has been reported by email to Cosh’s maker with a request for
+    # a new release if/when fixed.
+    /* bash */ ''
+      substituteInPlace $cargoDepsCopy/source-registry-*/sqlx-core-0.5.13/src/postgres/connection/executor.rs \
+        --replace-fail '.recv_expect(MessageFormat::ParseComplete)' '.recv_expect::<()>(MessageFormat::ParseComplete)'
+      substituteInPlace $cargoDepsCopy/source-registry-*/sqlx-core-0.5.13/src/postgres/copy.rs \
+        --replace-fail '.recv_expect(MessageFormat::ReadyForQuery)' '.recv_expect::<()>(MessageFormat::ReadyForQuery)' \
+        --replace-fail '.recv_expect(MessageFormat::CommandComplete).await?;' '.recv_expect::<()>(MessageFormat::CommandComplete).await?;'
+    '';
 
   # Makefile expects the binary at target/release/cosh, but the already-ran
   # cargoBuildHook builds with --target, so the binary ends up @
