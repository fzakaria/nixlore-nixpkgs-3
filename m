From: "Ghanta Venkata Gowri Varun Sai" <varunsaighanta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nmcli-hotspot: init at 0.1.4
Date: Tue, 15 Dec 2026 21:10:02 +0000
Message-ID: <602957.patch.fcbec0fb6d07@nixpkgs.nixlore.dev>
In-Reply-To: <602957@nixpkgs.nixlore.dev>
References: <602957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602957/commits/fcbec0fb6d071f7be080ec0cea641abec9fd7f76
X-GitHub-Login: varchargvg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmcli-hotspot/package.nix | 56 +++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/nm/nmcli-hotspot/package.nix

diff --git a/pkgs/by-name/nm/nmcli-hotspot/package.nix b/pkgs/by-name/nm/nmcli-hotspot/package.nix
new file mode 100644
index 000000000000..053d02c518dd
--- /dev/null
+++ b/pkgs/by-name/nm/nmcli-hotspot/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  versionCheckHook,
+  iw,
+  iproute2,
+  networkmanager,
+  iptables,
+  procps,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nmcli-hotspot";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "varchargvg";
+    repo = "nmcli-hotspot";
+    tag = finalAttrs.version;
+    hash = "sha256-T+81GeJCd6m+rt2OO8XVW9wWVPlTHISNfLdS9r+i3zo=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  postInstall = ''
+    wrapProgram $out/bin/nmcli-hotspot \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          iw
+          iproute2
+          networkmanager
+          iptables
+          procps
+        ]
+      }
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "NetworkManager-native virtual Wi-Fi AP manager for single-card hotspot sharing";
+    homepage = "https://github.com/varchargvg/nmcli-hotspot";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ varchargvg ];
+    mainProgram = "nmcli-hotspot";
+    platforms = lib.platforms.linux;
+  };
+})
