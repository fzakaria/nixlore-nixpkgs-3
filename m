From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-zulip: init at 25.11-unstable-2026-11-25
Date: Fri, 18 Dec 2026 21:58:27 +0000
Message-ID: <604420.patch.cc40e54c1d22@nixpkgs.nixlore.dev>
In-Reply-To: <604420@nixpkgs.nixlore.dev>
References: <604420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604420/commits/cc40e54c1d22615f8a71cbee4863c903246099e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4acdea7efccf710567abfc0b02e8c725c4d07cce)
---
 pkgs/by-name/ma/mautrix-zulip/package.nix | 46 +++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-zulip/package.nix

diff --git a/pkgs/by-name/ma/mautrix-zulip/package.nix b/pkgs/by-name/ma/mautrix-zulip/package.nix
new file mode 100644
index 000000000000..390d9a34fda5
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-zulip/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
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
+  # will become the default at the next release, other bridges already use it
+  tags = [ "goolm" ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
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
