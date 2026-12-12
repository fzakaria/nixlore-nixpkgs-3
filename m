From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.meteorjson: disable `test_deep_loads_with_small_stack`
Date: Sat, 12 Dec 2026 15:19:30 +0000
Message-ID: <601400.patch.edb5a1368528@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/edb5a13685283ad36722348f91f0903e67d493e6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151930.x6vFXGKKub1ZyUR64v4hqDAXzB286UOp2QyZn3CTXVw@z>

https://hydra.nixos.org/build/357381475/step/2/log

Locally reproducing the test failure shows that the segfault already
happens at import time. A stack size limit of 96K seems very low for
running Python in general, and the actual stack usage can vary depending
on various factors, so I don't think this test is very useful for us.
---
 pkgs/development/python-modules/meteorjson/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/meteorjson/default.nix b/pkgs/development/python-modules/meteorjson/default.nix
index 8ad10adb676e..0917b582b3a0 100644
--- a/pkgs/development/python-modules/meteorjson/default.nix
+++ b/pkgs/development/python-modules/meteorjson/default.nix
@@ -55,6 +55,13 @@ buildPythonPackage (finalAttrs: {
     pytz
   ];
 
+  disabledTestPaths = [
+    # Segfaults at import time. A stack size limit of 96K seems very low for
+    # running Python in general, and the actual stack usage can vary depending
+    # on various factors.
+    "test/test_issue19.py::test_deep_loads_with_small_stack"
+  ];
+
   meta = {
     changelog = "https://github.com/trailofbits/meteorjson/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Fast Python JSON library";
