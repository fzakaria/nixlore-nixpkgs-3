From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron_45: fix build
Date: Sat, 19 Dec 2026 20:23:14 +0000
Message-ID: <604789.patch.36987bcf1cd4@nixpkgs.nixlore.dev>
In-Reply-To: <604789@nixpkgs.nixlore.dev>
References: <604789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604789/commits/36987bcf1cd4b170b59de283c7889e87af5891dd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crubit used to fail with

    error[E0599]: no method named `try_to_target_usize` found for struct `rustc_type_ir::Const<I>` in the current scope
        --> cargo/cc_bindings_from_rs/generate_bindings/generate_bindings/../../../../cc_bindings_from_rs/generate_bindings/format_type.rs:2224:39
---
 pkgs/applications/networking/browsers/chromium/common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 217fa63eecbb..c06c9ead0e23 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -262,6 +262,12 @@ let
 
     patches =
       lib.optionals (!chromiumVersionAtLeast "157") [
+        (fetchpatch {
+          # https://github.com/google/crubit/pull/2095
+          url = "https://github.com/google/crubit/commit/c5262df866c8e16c7e53adf0e4e50203e6e11648.patch";
+          includes = [ "cc_bindings_from_rs/generate_bindings/format_type.rs" ];
+          hash = "sha256-HLfSp7DaLkhodjZDkzAnKtBPJz5D0x9JdbQQgrCD1tY=";
+        })
         (fetchpatch {
           # needed for patch below
           name = "partial-rustfmt.patch";
