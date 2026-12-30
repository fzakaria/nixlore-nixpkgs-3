From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elastop: init at 1.1.0
Date: Wed, 30 Dec 2026 19:44:02 +0000
Message-ID: <609549.patch.da09d20885d0@nixpkgs.nixlore.dev>
In-Reply-To: <609549@nixpkgs.nixlore.dev>
References: <609549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609549/commits/da09d20885d086118a57a4e260cbc5723dd5db04
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/acidvegas/elastop

Assisted-by: nix-init
---
 pkgs/by-name/el/elastop/package.nix | 35 +++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/el/elastop/package.nix

diff --git a/pkgs/by-name/el/elastop/package.nix b/pkgs/by-name/el/elastop/package.nix
new file mode 100644
index 000000000000..ecec432c9284
--- /dev/null
+++ b/pkgs/by-name/el/elastop/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "elastop";
+  version = "1.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "acidvegas";
+    repo = "elastop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0jwSVy524Nm/WH6grLtTUm24t1g524VcxHriaJgSWEg=";
+  };
+
+  vendorHash = "sha256-pRQR8/ujP6ljbbenkOkSAS3OpOxAn7wJvEmv7QfQbpc=";
+
+  ldflags = [ "-s" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "HTOP for Elasticsearch";
+    longDescription = "HTOP for Elasticsearch: a live terminal dashboard for cluster health, nodes, indices, indexing and search rates, memory, GC, disk and network";
+    homepage = "https://github.com/acidvegas/elastop";
+    changelog = "https://github.com/acidvegas/elastop/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "elastop";
+  };
+})
