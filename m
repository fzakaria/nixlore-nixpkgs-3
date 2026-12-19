From: "Julian Dannenberg" <julian@juhefa.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashit-boyter: init at 1.5.0
Date: Sat, 19 Dec 2026 08:29:55 +0000
Message-ID: <604573.patch.8b052cd38d2e@nixpkgs.nixlore.dev>
In-Reply-To: <604573@nixpkgs.nixlore.dev>
References: <604573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604573/commits/8b052cd38d2ebb8b07f00521937785792cf1f278
X-GitHub-Login: jdannenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashit-boyter/package.nix | 32 +++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ha/hashit-boyter/package.nix

diff --git a/pkgs/by-name/ha/hashit-boyter/package.nix b/pkgs/by-name/ha/hashit-boyter/package.nix
new file mode 100644
index 000000000000..5a32dd3748cd
--- /dev/null
+++ b/pkgs/by-name/ha/hashit-boyter/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "hashit";
+  version = "1.5.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "boyter";
+    repo = "hashit";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-B6oj8WO4CbQxJXHcBmEmshHMpUDSV5ny1zi7Z5/x3tU=";
+  };
+
+  vendorHash = null;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cross-platform tool to compute hashes of files quickly";
+    homepage = "https://github.com/boyter/hashit";
+    license = lib.licenses.mit;
+    mainProgram = "hashit";
+    maintainers = [ lib.maintainers.jdannenberg ];
+  };
+})
