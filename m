From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-irc: init at 0-unstable-2026-12-16
Date: Wed, 16 Dec 2026 19:14:59 +0000
Message-ID: <603358.patch.fa1af22813e5@nixpkgs.nixlore.dev>
In-Reply-To: <603358@nixpkgs.nixlore.dev>
References: <603358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603358/commits/fa1af22813e58036780f4d810e7bed675f4e764a
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-irc/package.nix | 44 +++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-irc/package.nix

diff --git a/pkgs/by-name/ma/mautrix-irc/package.nix b/pkgs/by-name/ma/mautrix-irc/package.nix
new file mode 100644
index 000000000000..6ec88a54db2f
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-irc/package.nix
@@ -0,0 +1,44 @@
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
+  pname = "mautrix-irc";
+  version = "0-unstable-2026-12-16";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "irc";
+    rev = "f125731c89a3090268c7f4b14709843bfac75d12";
+    hash = "sha256-O//5Txw9fxJSMFAneqcCsdGNltpx6crqc/aG7n+ncF0=";
+  };
+
+  vendorHash = "sha256-hzemx6QXGKEUANonWMrUxK8IyZmAFXQDnEFwhN6XLj8=";
+
+  buildInputs = (lib.optional (!withGoolm) olm);
+  tags = lib.optional (!withGoolm) "libolm";
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/mautrix/irc";
+    description = "Matrix-IRC DM puppeting bridge";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      logn
+    ];
+    mainProgram = "mautrix-irc";
+  };
+})
