From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-irc: init at 0-unstable-2026-12-16
Date: Wed, 16 Dec 2026 19:14:59 +0000
Message-ID: <603358.patch.214fdc1d8bff@nixpkgs.nixlore.dev>
In-Reply-To: <603358@nixpkgs.nixlore.dev>
References: <603358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603358/commits/214fdc1d8bffa3c7e237f2332b21042c89aa91b8
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-irc/package.nix | 36 +++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-irc/package.nix

diff --git a/pkgs/by-name/ma/mautrix-irc/package.nix b/pkgs/by-name/ma/mautrix-irc/package.nix
new file mode 100644
index 000000000000..bdd4262631d1
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-irc/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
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
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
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
