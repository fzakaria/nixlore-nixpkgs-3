From: "Julian Dannenberg" <julian@juhefa.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashit-boyter: init at 1.5.0
Date: Sat, 19 Dec 2026 08:29:55 +0000
Message-ID: <604573.patch.4197221dba84@nixpkgs.nixlore.dev>
In-Reply-To: <604573@nixpkgs.nixlore.dev>
References: <604573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604573/commits/4197221dba843a993f1878762e531d06d54fa2bc
X-GitHub-Login: jdannenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashit-boyter/package.nix | 30 +++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ha/hashit-boyter/package.nix

diff --git a/pkgs/by-name/ha/hashit-boyter/package.nix b/pkgs/by-name/ha/hashit-boyter/package.nix
new file mode 100644
index 000000000000..f425dbef6e19
--- /dev/null
+++ b/pkgs/by-name/ha/hashit-boyter/package.nix
@@ -0,0 +1,30 @@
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
