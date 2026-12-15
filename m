From: "varchargvg" <varunsaighanta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Create package.nix
Date: Tue, 15 Dec 2026 09:28:29 +0000
Message-ID: <602705.patch.609f0ee7eaf1@nixpkgs.nixlore.dev>
In-Reply-To: <602705@nixpkgs.nixlore.dev>
References: <602705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602705/commits/609f0ee7eaf117627e7b0084f178ff11f8bebf51
X-GitHub-Login: varchargvg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmcli-hotspot/package.nix | 53 +++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/nm/nmcli-hotspot/package.nix

diff --git a/pkgs/by-name/nm/nmcli-hotspot/package.nix b/pkgs/by-name/nm/nmcli-hotspot/package.nix
new file mode 100644
index 000000000000..05d9b747981b
--- /dev/null
+++ b/pkgs/by-name/nm/nmcli-hotspot/package.nix
@@ -0,0 +1,53 @@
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
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nmcli-hotspot";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "varchargvg";
+    repo = "nmcli-hotspot";
+    tag = finalAttrs.version;
+    hash = "sha256-YIjHf0yMZZBmsCtNXIim9kZrQI/TZ/xHZcyXAEzo/j8=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  makeFlags = [
+    "-f"
+    "MakeFile"
+    "PREFIX=${placeholder "out"}"
+  ];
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
+  meta = {
+    description = "NetworkManager-native virtual Wi-Fi AP manager for single-card hotspot sharing";
+    homepage = "https://github.com/varchargvg/nmcli-hotspot";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "nmcli-hotspot";
+    maintainers = with lib.maintainers; [ varchargvg ];
+  };
+})
