From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] unrar-free: symlink to unrar
Date: Sat, 12 Dec 2026 15:20:42 +0000
Message-ID: <601400.patch.e918bcd456c7@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/e918bcd456c70a0179d13dc06c6ff6c7c8053fed
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152042.-SnklGvY6l7zIyJI4WFs-h7EGuR8tzOdIv6uy5RReIg@z>

---
 pkgs/by-name/un/unrar-free/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/un/unrar-free/package.nix b/pkgs/by-name/un/unrar-free/package.nix
index 34ecfade007c..541f15f4bb7c 100644
--- a/pkgs/by-name/un/unrar-free/package.nix
+++ b/pkgs/by-name/un/unrar-free/package.nix
@@ -41,6 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  postInstall = ''
+    ln $out/bin/{unrar-free,unrar}
+  '';
+
   meta = {
     description = "Free utility to extract files from RAR archives";
     longDescription = ''
