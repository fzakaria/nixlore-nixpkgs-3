From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vips: install bash completion
Date: Sun, 29 Nov 2026 16:23:46 +0000
Message-ID: <595108.patch.46ecd87d3582@nixpkgs.nixlore.dev>
In-Reply-To: <595108@nixpkgs.nixlore.dev>
References: <595108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595108/commits/46ecd87d35827c57cdd1ed7b034e71d0ded38edd
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vips/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 6c56059b1fe7..80ccd45bb96b 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -6,6 +6,7 @@
   # Native build inputs
   gi-docgen,
   gobject-introspection,
+  installShellFiles,
   meson,
   ninja,
   pkg-config,
@@ -88,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   nativeBuildInputs = [
+    installShellFiles
     meson
     ninja
     pkg-config
@@ -152,6 +154,10 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
   nativeCheckInputs = [ bc ];
 
+  postInstall = ''
+    installShellCompletion --bash --name vips ../completions/vips-completion.bash
+  '';
+
   postFixup = ''
     moveToOutput "share/doc" "$devdoc"
   '';
