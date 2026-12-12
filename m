From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] qt5.wrapQtAppsHook: propagate qtwayland to the target platform
Date: Sat, 12 Dec 2026 15:20:30 +0000
Message-ID: <601400.patch.506dc1a8278b@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/506dc1a8278bfa4ccc02eea2bdfdd86b9b987262
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152030.Lp9QJHvHONpn8yWMbluoFZFucRFV_tyPjN2oWOredac@z>

---
 pkgs/development/libraries/qt-5/5.15/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 5ef17e29aa22..1d2ec39d77dc 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -308,6 +308,10 @@ let
             makeBinaryWrapper
           ]
           ++ lib.optional stdenv.hostPlatform.isLinux qtwayland.dev;
+          # Host platform qtwayland for the wrappers.  With strictDeps and in
+          # cross builds, qtHostPathHook ignores the build platform copy above,
+          # which then only provides tools on PATH, such as qmlcachegen.
+          depsTargetTargetPropagated = lib.optional stdenv.targetPlatform.isLinux qtwayland.dev;
           passthru.tests = callPackages ../../qt-6/tests/wrap-qt-apps-hook.nix {
             inherit qtbase wrapQtAppsHook;
           };
