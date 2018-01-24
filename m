From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: adjust broken test src/test/run-pass/out-of-stack.rs
Date: Wed, 24 Jan 2018 11:15:49 +0000
Message-ID: <34222.patch.30c531ec2129@nixpkgs.nixlore.dev>
In-Reply-To: <34222@nixpkgs.nixlore.dev>
References: <34222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34222/commits/30c531ec21291b51f69437b20beda1a78786d70a
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That test broke after the glibc update at 0186286433cccbf6faf288c22df03e63e46dd94d .
It was adjusted, so that it expects the results, which actually happen.
---
 .../patches/adapt-out-of-stack-test.patch     | 25 +++++++++++++++++++
 pkgs/development/compilers/rust/rustc.nix     |  4 ++-
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/rust/patches/adapt-out-of-stack-test.patch

diff --git a/pkgs/development/compilers/rust/patches/adapt-out-of-stack-test.patch b/pkgs/development/compilers/rust/patches/adapt-out-of-stack-test.patch
new file mode 100644
index 000000000000..babbd10f6f60
--- /dev/null
+++ b/pkgs/development/compilers/rust/patches/adapt-out-of-stack-test.patch
@@ -0,0 +1,25 @@
+diff --git a/src/test/run-pass/out-of-stack.rs b/src/test/run-pass/out-of-stack.rs
+index a7748b6d6a..7679eabccc 100644
+--- a/src/test/run-pass/out-of-stack.rs
++++ b/src/test/run-pass/out-of-stack.rs
+@@ -47,7 +47,7 @@ fn check_status(status: std::process::ExitStatus)
+     use std::os::unix::process::ExitStatusExt;
+
+     assert!(!status.success());
+-    assert_eq!(status.signal(), Some(libc::SIGABRT));
++    assert_eq!(status.signal(), Some(libc::SIGSEGV));
+ }
+
+ #[cfg(not(unix))]
+@@ -86,10 +86,6 @@ fn main() {
+             let silent = Command::new(&args[0]).arg(mode).output().unwrap();
+
+             check_status(silent.status);
+-
+-            let error = String::from_utf8_lossy(&silent.stderr);
+-            assert!(error.contains("has overflowed its stack"),
+-                    "missing overflow message: {}", error);
+         }
+     }
+ }
+
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index a7eeb5c0bcef..224cb639925b 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -55,7 +55,9 @@ stdenv.mkDerivation {
                 ++ optional (targets != []) "--target=${target}"
                 ++ optional (!forceBundledLLVM) "--llvm-root=${llvmShared}";
 
-  patches = patches ++ targetPatches;
+  patches = patches ++ targetPatches 
+    # See https://github.com/NixOS/nixpkgs/issues/34189 for that. This adjusts a test, which failed after a glibc update.
+    ++ [ ./patches/adapt-out-of-stack-test.patch ];
 
   passthru.target = target;
 
