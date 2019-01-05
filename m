From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] patchutils: fix inter-dependencies
Date: Sat, 05 Jan 2019 13:29:18 +0000
Message-ID: <53449.patch.6455eb85cd67@nixpkgs.nixlore.dev>
In-Reply-To: <53449@nixpkgs.nixlore.dev>
References: <53449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53449/commits/6455eb85cd6715c52b6f7900b900219b3e7581a9
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/patchutils/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/tools/text/patchutils/default.nix b/pkgs/tools/text/patchutils/default.nix
index 2a7dc6fab7af..3c91a4f62d0f 100644
--- a/pkgs/tools/text/patchutils/default.nix
+++ b/pkgs/tools/text/patchutils/default.nix
@@ -15,6 +15,19 @@ stdenv.mkDerivation rec {
     perl
   ];
 
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  # The different tools depend on each other, for example `splitdiff` calls
+  # `lsdiff`.
+  postInstall = ''
+    for bin in $out/bin/*; do
+      wrapProgram "$bin" \
+        --prefix PATH : "$out/bin"
+    done
+  '';
+
   hardeningDisable = [ "format" ];
 
   doCheck = false; # fails
