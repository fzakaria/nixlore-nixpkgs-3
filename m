From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] Apparently now monotoneViz source got fixed
Date: Sat, 13 Sep 2014 16:03:04 +0000
Message-ID: <4065.patch.57e0b9de6593@nixpkgs.nixlore.dev>
In-Reply-To: <4065@nixpkgs.nixlore.dev>
References: <4065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4065/commits/57e0b9de659314413439438636987be72e8fac24
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/version-management/monotone-viz/mtn-head.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/monotone-viz/mtn-head.nix b/pkgs/applications/version-management/monotone-viz/mtn-head.nix
index 541dbc61341e..b9a2daade5b5 100644
--- a/pkgs/applications/version-management/monotone-viz/mtn-head.nix
+++ b/pkgs/applications/version-management/monotone-viz/mtn-head.nix
@@ -2,9 +2,9 @@ args : with args;
 rec {
   srcDrv = fetchmtn {
     name = "monotone-viz-mtn-checkout";
-    dbs = [ "code.monotone.ca/contrib" ];
+    dbs = ["monotone.mtn-host.prjek.net"];
     selector = "c3fdb3af1c7c89989c7da8062bb62203f2aaccf0";
-    branch = "ca.monotone.monotone-viz.new-stdio";
+    branch = "net.venge.monotone-viz.new-stdio";
     sha256 = "661c6a49d442b7e5a7ba455bb9a892e7e12b3968c2ddd69375e7bd0cd0b3ecb9";
   };
   src = srcDrv + "/";
