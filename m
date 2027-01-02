From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.spook: disable tests checking for exact version numbers
Date: Sat, 02 Jan 2027 02:58:19 +0000
Message-ID: <610403.patch.e92ad93ec619@nixpkgs.nixlore.dev>
In-Reply-To: <610403@nixpkgs.nixlore.dev>
References: <610403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610403/commits/e92ad93ec619604bc4f699da04c31f890a62a0aa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/spook/package.nix       | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/spook/package.nix b/pkgs/servers/home-assistant/custom-components/spook/package.nix
index ae306ff3586a..2a91c8e5bfa8 100644
--- a/pkgs/servers/home-assistant/custom-components/spook/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/spook/package.nix
@@ -91,6 +91,11 @@ buildHomeAssistantComponent (finalAttrs: {
     "zwave_js"
   ];
 
+  disabledTests = [
+    # tests check the exact library version
+    "_is_the_one_home_assistant_runs"
+  ];
+
   disabledTestPaths = [
     # trying to write broken filename
     "tests/icons/test_local_icons.py::test_a_name_that_is_not_utf8_can_be_stored"
