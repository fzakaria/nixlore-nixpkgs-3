From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-bluesky: init at 25.10-unstable-2026-12-05
Date: Wed, 16 Dec 2026 19:14:49 +0000
Message-ID: <603356.patch.10bd13b1aab4@nixpkgs.nixlore.dev>
In-Reply-To: <603356@nixpkgs.nixlore.dev>
References: <603356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603356/commits/10bd13b1aab4e86bd10a0c2683f42b08666b63a9
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-bluesky/package.nix | 51 +++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-bluesky/package.nix

diff --git a/pkgs/by-name/ma/mautrix-bluesky/package.nix b/pkgs/by-name/ma/mautrix-bluesky/package.nix
new file mode 100644
index 000000000000..c4d5b9a1088f
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-bluesky/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  olm,
+  nix-update-script,
+  # Setting this option to false will disable the use of goolm and force the use
+  # of libolm for end-to-end encryption. goolm has become the default upstream
+  # since December 2026.
+  withGoolm ? true,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mautrix-bluesky";
+  # mautrix-bsky hasn't seen releases since 2025, but there are important changes like
+  # bumps to mautrix-go
+  version = "25.10-unstable-2026-12-05";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "bluesky";
+    rev = "36d9fa307712fc3c4ac71249085abf8991d4b9c4";
+    hash = "sha256-P1zwlVzul6PWr9zmzlg7G/ls3d8Hhh+eMyVCaNk6F1s=";
+  };
+
+  vendorHash = "sha256-dkcOc5Gwayeiq9n8N4TZ1VvzJ80BwysFGQdw7zacqjE=";
+
+  ldflags = [
+    "-X"
+    "main.Tag=v0.2510.0"
+  ];
+
+  buildInputs = (lib.optional (!withGoolm) olm);
+  tags = lib.optional (!withGoolm) "libolm";
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/mautrix/bluesky";
+    description = "Matrix-Bluesky DM puppeting bridge";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      logn
+    ];
+    mainProgram = "mautrix-bluesky";
+  };
+})
