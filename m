From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-zulip: init at 25.11-unstable-2026-11-25
Date: Wed, 16 Dec 2026 19:15:11 +0000
Message-ID: <603361.patch.3b5806c43b0d@nixpkgs.nixlore.dev>
In-Reply-To: <603361@nixpkgs.nixlore.dev>
References: <603361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603361/commits/3b5806c43b0d7b3c887e2e30fb59456f65e95fe0
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-zulip/package.nix | 51 +++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-zulip/package.nix

diff --git a/pkgs/by-name/ma/mautrix-zulip/package.nix b/pkgs/by-name/ma/mautrix-zulip/package.nix
new file mode 100644
index 000000000000..83e9e1dd4a76
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-zulip/package.nix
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
+  pname = "mautrix-zulip";
+  # mautrix-zulip hasn't seen releases since 2025, but there are important changes like
+  # bumps to mautrix-go
+  version = "25.11-unstable-2026-11-25";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "zulip";
+    rev = "6ead0e6332e7734b9343f3fa493a2f3151916bb4";
+    hash = "sha256-pgm+TPUvJFV4kSAXzWb3stTyw0hwrzhJNbyvKJ0bVUk=";
+  };
+
+  vendorHash = "sha256-EFKKYdw6lz1wl1mzkYhCzIssN6gZZeErjSxIb2LArFU=";
+
+  ldflags = [
+    "-X"
+    "main.Tag=v0.2511.0"
+  ];
+
+  buildInputs = (lib.optional (!withGoolm) olm);
+  tags = [ (if withGoolm then "goolm" else "libolm") ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/mautrix/zulip";
+    description = "Matrix-Zulip DM puppeting bridge";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      logn
+    ];
+    mainProgram = "mautrix-zulip";
+  };
+})
