From: "Josef Grieb" <josef.grieb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] workmux: 0.1.184 -> 0.1.284, use installAgentSkills
Date: Fri, 04 Dec 2026 13:06:01 +0000
Message-ID: <597493.patch.1dbab8191c41@nixpkgs.nixlore.dev>
In-Reply-To: <597493@nixpkgs.nixlore.dev>
References: <597493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597493/commits/1dbab8191c412a2192de397f17e40c1dd34ce6cb
X-GitHub-Login: 1Jo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204130601.VBuowh1G05mj-FVApL1J-1G6cQ1lkZ3bHpSLwaKsH0s@z>

---
 pkgs/by-name/wo/workmux/package.nix | 35 ++++++++++++++++-------------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/wo/workmux/package.nix b/pkgs/by-name/wo/workmux/package.nix
index dddef2c5208a..750b2ab2b557 100644
--- a/pkgs/by-name/wo/workmux/package.nix
+++ b/pkgs/by-name/wo/workmux/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   gitMinimal,
+  installAgentSkills,
   installShellFiles,
   versionCheckHook,
   writableTmpDirAsHomeHook,
@@ -12,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "workmux";
-  version = "0.1.184";
+  version = "0.1.284";
 
   __structuredAttrs = true;
 
@@ -20,12 +21,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "raine";
     repo = "workmux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zrR1CNkAl9KiQp6B0cY/5kIh21zRDVVX67hSz3KtJCM=";
+    hash = "sha256-UHfMPyxXVB+aSwKiQ6LJnW+giXKaXpDAounPlXlfE6g=";
   };
 
-  cargoHash = "sha256-2Q8ronyiU1ATwxMnWvr/rp7M09lphzHOUpvTyToVi/g=";
+  cargoHash = "sha256-sDWqtgvjedaqn1trzfmrT5rmL7EUXG9d6XNeDi0p7YY=";
 
   nativeBuildInputs = [
+    installAgentSkills
     installShellFiles
     writableTmpDirAsHomeHook
   ];
@@ -33,23 +35,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeCheckInputs = [ gitMinimal ];
 
   checkFlags = [
-    # Sandbox RPC and network proxy tests bind Unix/TCP sockets, which the
-    # Nix build sandbox on Darwin doesn't permit.
+    # Sandbox RPC, network proxy and port tests bind Unix/TCP sockets, which
+    # the Nix build sandbox on Darwin doesn't permit.
     "--skip=sandbox::network_proxy::tests"
     "--skip=sandbox::rpc::tests"
+    "--skip=command::close::tests::sandbox_guest_close_sends_rpc_request"
+    "--skip=remote::credentials::tests::busy_ports_are_detected"
+    # File system watches fail to register in the Nix build sandbox on Darwin.
+    "--skip=command::sidebar::daemon::workers::tests::git_watch_churn_delivers_events_and_stops"
+    "--skip=command::sidebar::daemon::workers::tests::positive_root_cache_rediscovers_nested_repository"
+    "--skip=command::sidebar::daemon::workers::tests::project_config_watcher_recovers_registration_and_directory_replacement"
   ];
 
-  postInstall =
-    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      installShellCompletion --cmd workmux \
-        --bash <($out/bin/workmux completions bash) \
-        --fish <($out/bin/workmux completions fish) \
-        --zsh <($out/bin/workmux completions zsh)
-    ''
-    + ''
-      mkdir -p $out/share/workmux
-      cp -r skills $out/share/workmux/skills
-    '';
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd workmux \
+      --bash <($out/bin/workmux completions bash) \
+      --fish <($out/bin/workmux completions fish) \
+      --zsh <($out/bin/workmux completions zsh)
+  '';
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
