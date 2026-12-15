From: "varchargvg" <varunsaighanta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Create package.nix
Date: Tue, 15 Dec 2026 03:20:50 +0000
Message-ID: <602623.patch.24d3aa8748a8@nixpkgs.nixlore.dev>
In-Reply-To: <602623@nixpkgs.nixlore.dev>
References: <602623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602623/commits/24d3aa8748a8cbce3b51e4176bcb8851773b6050
X-GitHub-Login: varchargvg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmcli-hotspot/package.nix | 52 +++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/nm/nmcli-hotspot/package.nix

diff --git a/pkgs/by-name/nm/nmcli-hotspot/package.nix b/pkgs/by-name/nm/nmcli-hotspot/package.nix
new file mode 100644
index 000000000000..d521a277311c
--- /dev/null
+++ b/pkgs/by-name/nm/nmcli-hotspot/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  iw,
+  iproute2,
+  networkmanager,
+  iptables,
+  procps,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nmcli-hotspot";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "varchargvg";
+    repo = "nmcli-hotspot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installFlags = [ "PREFIX=$(out)" ];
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
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "NetworkManager-native virtual Wi-Fi AP manager for single-card hotspot sharing";
+    homepage = "https://github.com/varchargvg/nmcli-hotspot";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ varchargvg ];
+    platforms = lib.platforms.linux;
+    mainProgram = "nmcli-hotspot";
+  };
+})
