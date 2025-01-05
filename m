From: "lzcunt" <lzcunt@rawr.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] libsmarter: init at 0-unstable-2026-07-18
Date: Sun, 05 Jan 2025 09:47:45 +0000
Message-ID: <371092.patch.8e57c3ffa5f1@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092/commits/8e57c3ffa5f1647af68b41fc32776326e0659309
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsmarter/package.nix | 35 ++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/li/libsmarter/package.nix

diff --git a/pkgs/by-name/li/libsmarter/package.nix b/pkgs/by-name/li/libsmarter/package.nix
new file mode 100644
index 000000000000..c3f6fc9e6c77
--- /dev/null
+++ b/pkgs/by-name/li/libsmarter/package.nix
@@ -0,0 +1,35 @@
+{
+  fetchFromGitHub,
+  stdenvNoCC,
+  lib,
+  meson,
+  ninja,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "libsmarter";
+  version = "0-unstable-2026-07-18";
+
+  src = fetchFromGitHub {
+    owner = "managarm";
+    repo = "libsmarter";
+    rev = "810746abbf03db3d95e49754a137d4417e216832";
+    sha256 = "sha256-2PN6qc62n/311WXx7iMoDeQgG2IO5CATJc6choox4l0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "More powerful reference-counting smart pointers for C++";
+    homepage = "https://github.com/managarm/libsmarter";
+    platforms = lib.platforms.all;
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ lzcunt ];
+  };
+}
