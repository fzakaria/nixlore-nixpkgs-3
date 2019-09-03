From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/81] nix-doc-tools: adds a shell hook for user-friendlyness.
Date: Tue, 03 Sep 2019 17:42:51 +0000
Message-ID: <68020.patch.841e6a316fd2@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/841e6a316fd2868654132c22814d3e11c75919f9
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index 036f667f41e5..aeced9a1246b 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -183,5 +183,23 @@ in stdenvNoCC.mkDerivation {
     docs-build $out
   '';
 
+  # Prints a preamble for direct help.
+  # FIXME: Add link to the manual html page for more details about authoring.
+  shellHook = ''
+    export IN_NIXPKGS_DOCS_SHELL+=1
+    if (( IN_NIXPKGS_DOCS_SHELL == 1 )); then
+    cat <<-EOF
+      Quick tips:
+
+       * Use docs-generate to generate dynamic content.
+       * Use docs-build to build the documentation.
+       * Use docs-validate to validate and debug issues.
+
+      Look at the manual for more information about authoring.
+       -> https://nixos.org/nixpkgs/manual/chap-contributing.html
+    EOF
+    fi
+  '';
+
   installPhase = ":";
 }
