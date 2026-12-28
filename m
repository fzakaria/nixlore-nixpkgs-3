From: "Red Earth" <redearth@50335033.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dnspyre: init at 3.12.0
Date: Mon, 28 Dec 2026 12:54:56 +0000
Message-ID: <608467.patch.ed8d86509da0@nixpkgs.nixlore.dev>
In-Reply-To: <608467@nixpkgs.nixlore.dev>
References: <608467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608467/commits/ed8d86509da07ce769e6e141e12f191f6afcec24
X-GitHub-Login: redelfive0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnspyre/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnspyre/package.nix

diff --git a/pkgs/by-name/dn/dnspyre/package.nix b/pkgs/by-name/dn/dnspyre/package.nix
new file mode 100644
index 000000000000..310f0273b31d
--- /dev/null
+++ b/pkgs/by-name/dn/dnspyre/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  stdenv,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "dnspyre";
+  version = "3.12.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Tantalor93";
+    repo = "dnspyre";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-gHKT/MKdWedwDm7aVVZdS/F2ukhup1JTDu94Pq1VDoA=";
+  };
+
+  vendorHash = "sha256-dcr7I8G8BJd/4nlvy+Ig1So2S4PmVX/KthcPiPFP1Gg=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "github.com/tantalor93/dnspyre/v3/cmd.Version=${finalAttrs.version}-${stdenv.hostPlatform.go.GOOS}-${stdenv.hostPlatform.go.GOARCH}"
+  ];
+
+  meta = {
+    description = "CLI tool for a high QPS DNS benchmark";
+    changelog = "https://github.com/Tantalor93/dnspyre/releases/tag/v${finalAttrs.version}";
+    homepage = "https://tantalor93.github.io/dnspyre/";
+    license = lib.licenses.mit;
+    mainProgram = "dnspyre";
+    maintainers = with lib.maintainers; [ redearth ];
+  };
+})
