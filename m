From: "Petr Hodina" <petr.hodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pil-squasher: init at 0-unstable-2024-06-11
Date: Thu, 17 Dec 2026 12:41:58 +0000
Message-ID: <603752.patch.9e625ee80413@nixpkgs.nixlore.dev>
In-Reply-To: <603752@nixpkgs.nixlore.dev>
References: <603752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603752/commits/9e625ee80413f763c2d8c65bb0e60e760a1929eb
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 pkgs/by-name/pi/pil-squasher/package.nix | 35 ++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pi/pil-squasher/package.nix

diff --git a/pkgs/by-name/pi/pil-squasher/package.nix b/pkgs/by-name/pi/pil-squasher/package.nix
new file mode 100644
index 000000000000..b44702dc16dd
--- /dev/null
+++ b/pkgs/by-name/pi/pil-squasher/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "pil-squasher";
+  version = "0-unstable-2024-06-11";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "linux-msm";
+    repo = "pil-squasher";
+    rev = "3c9f8b8756ba6e4dbf9958570fd4c9aea7a70cf4";
+    hash = "sha256-MEW85w3RQhY3tPaWtH7OO22VKZrjwYUWBWnF3IF4YC0=";
+  };
+
+  makeFlags = [ "prefix=${placeholder "out"}" ];
+
+  strictDeps = true;
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Squash split Qualcomm PIL firmware images (mdt + bXX) into a single mbn";
+    homepage = "https://github.com/linux-msm/pil-squasher";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ phodina ];
+    mainProgram = "pil-squasher";
+    platforms = lib.platforms.linux;
+  };
+}
