From: "Alin" <alin@alin.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kula: init at 0.23.0
Date: Mon, 28 Dec 2026 21:07:48 +0000
Message-ID: <608665.patch.67ff37851ad5@nixpkgs.nixlore.dev>
In-Reply-To: <608665@nixpkgs.nixlore.dev>
References: <608665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608665/commits/67ff37851ad5bc3e599655a1b2c8757e738b841b
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kula/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ku/kula/package.nix

diff --git a/pkgs/by-name/ku/kula/package.nix b/pkgs/by-name/ku/kula/package.nix
new file mode 100644
index 000000000000..ecda8e65bb15
--- /dev/null
+++ b/pkgs/by-name/ku/kula/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kula";
+  version = "0.23.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "c0m4r";
+    repo = "kula";
+    tag = finalAttrs.version;
+    hash = "sha256-D79lgwY4hYMPBz2+KCnLF2yPILhbtvgJrZGWN+W/Xig=";
+  };
+
+  vendorHash = "sha256-gdOYNtBbCvDQBuVLo3f4QpagU3agVzdGm8D0pvkfl2c=";
+
+  ldflags = [ "-s" ];
+
+  subPackages = [
+    "cmd/kula"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Real-time, self-contained Linux® monitoring tool";
+    homepage = "https://github.com/c0m4r/kula";
+    changelog = "https://github.com/c0m4r/kula/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ alinnow ];
+    mainProgram = "kula";
+    platforms = lib.platforms.linux;
+  };
+})
