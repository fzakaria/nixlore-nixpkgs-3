From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ibus.installedTests: fix build failure
Date: Sun, 27 Dec 2026 15:46:24 +0000
Message-ID: <608107.patch.f46d15538953@nixpkgs.nixlore.dev>
In-Reply-To: <608107@nixpkgs.nixlore.dev>
References: <608107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608107/commits/f46d155389538c245d7bf2bac90de2a89663c91f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes the following issues.

vulkan probe warning causing the test to error:
fixed by forcing cairo (software) rendering

ibus-daemon not running before the test starts:
fixed by waiting for service to start

panel causing errors:
fixed by disabling panel for daemon

Assisted-By: pi (gpt-6.1-sol)
(cherry picked from commit 05e568f713d3c538412b905ea9c912fce9b149f8)
---
 nixos/tests/installed-tests/ibus.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/installed-tests/ibus.nix b/nixos/tests/installed-tests/ibus.nix
index 8cae29112f98..a8812e7ea889 100644
--- a/nixos/tests/installed-tests/ibus.nix
+++ b/nixos/tests/installed-tests/ibus.nix
@@ -4,17 +4,26 @@ makeInstalledTest {
   tested = pkgs.ibus;
 
   testConfig = {
+    # These input-method tests do not need GPU rendering. Use Cairo to avoid
+    # probing unavailable Vulkan devices, whose warnings are fatal under GTest.
+    environment.variables.GSK_RENDERER = "cairo";
+
     i18n.supportedLocales = [ "all" ];
     i18n.inputMethod = {
       enable = true;
       type = "ibus";
     };
     systemd.user.services.ibus-daemon = {
-      serviceConfig.ExecStart = "${pkgs.ibus}/bin/ibus-daemon --xim --verbose";
+      path = [ pkgs.ibus ];
+      script = "ibus-daemon --xim --verbose --panel=disable";
       wantedBy = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
     };
   };
 
+  preTestScript = ''
+    machine.wait_for_unit("ibus-daemon.service", user="root")
+  '';
+
   withX11 = true;
 }
