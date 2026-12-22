From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owncloud-client6: init at 6.0.3
Date: Tue, 22 Dec 2026 11:21:04 +0000
Message-ID: <605954.patch.bab90e2a0030@nixpkgs.nixlore.dev>
In-Reply-To: <605954@nixpkgs.nixlore.dev>
References: <605954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605954/commits/bab90e2a003067a66d4194730259d21dbd4e59f0
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222112104.bMixsjGpGAWgWExXghdwPpoqTYohRX_NCHCm5kmAeq0@z>

Version 7 of the client drops support for ownCloud Classic
servers. This pins the 6.x series so Classic users keep a
supported client once owncloud-client moves to 7.

Co-authored-by: Ross George <rpgeorg@clemson.edu>
---
 pkgs/by-name/ow/owncloud-client6/package.nix | 79 ++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ow/owncloud-client6/package.nix

diff --git a/pkgs/by-name/ow/owncloud-client6/package.nix b/pkgs/by-name/ow/owncloud-client6/package.nix
new file mode 100644
index 000000000000..10faf50423f3
--- /dev/null
+++ b/pkgs/by-name/ow/owncloud-client6/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchFromGitHub,
+  nix-update-script,
+  qt6Packages,
+  # nativeBuildInputs
+  pkg-config,
+  cmake,
+  kdePackages,
+  # buildInputs
+  sqlite,
+  libsecret,
+  libre-graph-api-cpp-qt-client,
+  kdsingleapplication,
+  ## darwin only
+  libinotify-kqueue,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "owncloud-client";
+  version = "6.0.3";
+
+  src = fetchFromGitHub {
+    owner = "owncloud";
+    repo = "client";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RNa3i+Qf/cPE+TvYFt5FjbQcHgep3z/XBzno/EyJ3EQ==";
+  };
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kdePackages.extra-cmake-modules
+    qt6Packages.qttools
+    sqlite
+    libsecret
+    qt6Packages.qtbase
+    qt6Packages.qtsvg # Needed for the systray icon
+    qt6Packages.qtkeychain
+    libre-graph-api-cpp-qt-client
+    kdsingleapplication
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libinotify-kqueue
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v(6\\..*)"
+    ];
+  };
+
+  meta = {
+    description = "Desktop sync client for ownCloud (version 6, last to support ownCloud Classic servers)";
+    longDescription = ''
+      Desktop client to synchronise files with an ownCloud server.
+
+      This package tracks the 6.x series. From version 7, the client
+      only supports ownCloud Infinite Scale (oCIS); version 6 is the
+      last series that works with ownCloud Classic (10.x) servers.
+      Use pkgs.owncloud-client if you only connect to oCIS.
+    '';
+    homepage = "https://owncloud.org";
+    changelog = "https://github.com/owncloud/client/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ hellwolf ];
+    mainProgram = "owncloud";
+    platforms = lib.platforms.unix;
+  };
+})
