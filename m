From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustup: add helper to bring dev pkgs in for compilition
Date: Tue, 10 Dec 2019 19:42:41 +0000
Message-ID: <75453.patch.777d451fe7d5@nixpkgs.nixlore.dev>
In-Reply-To: <75453@nixpkgs.nixlore.dev>
References: <75453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75453/commits/777d451fe7d5c806777fd08c021434a5d0c8e19c
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/rustup/with-dev.nix            | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/tools/rust/rustup/with-dev.nix

diff --git a/pkgs/development/tools/rust/rustup/with-dev.nix b/pkgs/development/tools/rust/rustup/with-dev.nix
new file mode 100644
index 000000000000..3f41d399f6ea
--- /dev/null
+++ b/pkgs/development/tools/rust/rustup/with-dev.nix
@@ -0,0 +1,19 @@
+{ rustup, runCommand, makeWrapper, pkgsHostTarget
+, name ? (let p = builtins.parseDrvName rustup.name; in "${p.name}-with-dev-${p.version}")
+, devPkgs }:
+
+runCommand name {
+  inherit (rustup) version;
+
+  nativeBuildInputs = [ makeWrapper ];
+  # Setup hook of pkg-config will set `$PKG_CONFIG_PATH`
+  buildInputs = [ rustup pkgsHostTarget.pkg-config ] ++ devPkgs;
+  preferLocalBuild = true;
+
+} ''
+  cp -r ${rustup} $out
+  chmod -R +w $out
+  wrapProgram $out/bin/rustup \
+    --prefix PKG_CONFIG_PATH ":" "$PKG_CONFIG_PATH" \
+    --prefix PATH ":" "${pkgsHostTarget.pkg-config}/bin"
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae495eb019ba..d8a96bf063a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8708,6 +8708,7 @@ in
   rustup = callPackage ../development/tools/rust/rustup {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
   };
+  rustup-with-dev = { devPkgs }: callPackage ../development/tools/rust/rustup/with-dev.nix { inherit devPkgs; };
 
   sagittarius-scheme = callPackage ../development/compilers/sagittarius-scheme {};
 
