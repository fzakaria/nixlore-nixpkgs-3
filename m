From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shh: 2026.3.8 -> 2026.12.27
Date: Wed, 30 Dec 2026 16:29:46 +0000
Message-ID: <609492.patch.edb0bd8eb691@nixpkgs.nixlore.dev>
In-Reply-To: <609492@nixpkgs.nixlore.dev>
References: <609492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609492/commits/edb0bd8eb69146fbda41e71ee35e343d84127b3f
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shh/fix_run_checks.patch | 29 ------------------------
 pkgs/by-name/sh/shh/package.nix          | 16 +++++++------
 2 files changed, 9 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shh/fix_run_checks.patch

diff --git a/pkgs/by-name/sh/shh/fix_run_checks.patch b/pkgs/by-name/sh/shh/fix_run_checks.patch
deleted file mode 100644
index f82775289f87..000000000000
--- a/pkgs/by-name/sh/shh/fix_run_checks.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-commit ec60c5de54b7d8500e02f78d6d8ade1b26bb2876
-Author: kuflierl <41301536+kuflierl@users.noreply.github.com>
-Date:   Tue Mar 31 20:39:34 2026 +0200
-
-    fix(tests): add support for nix-build-system for tests
-
-diff --git a/src/systemd/resolver.rs b/src/systemd/resolver.rs
-index 729dab7..44939d2 100644
---- a/src/systemd/resolver.rs
-+++ b/src/systemd/resolver.rs
-@@ -610,15 +610,12 @@ mod tests {
-         let OptionValue::List(opt_list) = &candidates[0].value else {
-             panic!();
-         };
--        assert!(opt_list.values.contains(&"/boot".to_owned()));
-         assert!(opt_list.values.contains(&"/dev".to_owned()));
-         assert!(opt_list.values.contains(&"/etc".to_owned()));
--        assert!(opt_list.values.contains(&"/home".to_owned()));
--        assert!(opt_list.values.contains(&"/root".to_owned()));
--        assert!(opt_list.values.contains(&"/sys".to_owned()));
-+        assert!(opt_list.values.contains(&"/nix".to_owned()));
-+        assert!(opt_list.values.contains(&"/bin".to_owned()));
-+        assert!(opt_list.values.contains(&"/build".to_owned()));
-         assert!(opt_list.values.contains(&"/tmp".to_owned()));
--        assert!(opt_list.values.contains(&"/usr".to_owned()));
--        assert!(opt_list.values.contains(&"/var".to_owned()));
-         assert!(!opt_list.values.contains(&"/proc".to_owned()));
-         assert!(!opt_list.values.contains(&"/run".to_owned()));
- 
diff --git a/pkgs/by-name/sh/shh/package.nix b/pkgs/by-name/sh/shh/package.nix
index 896b1c872806..72ab7d700aa4 100644
--- a/pkgs/by-name/sh/shh/package.nix
+++ b/pkgs/by-name/sh/shh/package.nix
@@ -16,20 +16,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "shh";
-  version = "2026.3.8";
+  version = "2026.12.27";
 
   src = fetchFromGitHub {
     owner = "desbma";
     repo = "shh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PWbPyhn103eLHelhf+m1iIIaKDCooiIRMzrn9xPTzoA=";
+    hash = "sha256-DOWjDS5wUta1xk4Ye1XVaSQhIkoBmExIZ0vSrZ/vHow=";
   };
 
-  cargoHash = "sha256-zE4qRXrQHqppTmZ9rHeqt4mvMgoRIzX73/CPf4IRgYo=";
-
-  patches = [
-    ./fix_run_checks.patch
-  ];
+  cargoHash = "sha256-htB7wFiT1kJgoI9m3QfsPBnLFqyY4XUil49DQoRr/cY=";
 
   env = {
     SHH_STRACE_BIN_PATH = lib.getExe strace;
@@ -44,6 +40,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ (lib.optional (!isNativeDocgen) strace);
 
+  checkFlags = [
+    # these tests chmod files with setuid or setgid permissions
+    "--skip=summarize::handlers::process::tests::exec_granting_privileges"
+    "--skip=summarize::handlers::process::tests::exec_granting_privileges_script"
+  ];
+
   # todo elvish
   postInstall = lib.optionalString enableDocumentationGeneration ''
     mkdir -p target/{mangen,shellcomplete}
