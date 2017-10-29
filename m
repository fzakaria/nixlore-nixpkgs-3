From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdirsyncer: added requests_oauthlib to propagatedBuildInputs
Date: Sun, 29 Oct 2017 10:02:43 +0000
Message-ID: <30921.patch.335add9e0c18@nixpkgs.nixlore.dev>
In-Reply-To: <30921@nixpkgs.nixlore.dev>
References: <30921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30921/commits/335add9e0c187e070e349328f2a2c5cfb992544d
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vdirsyncer requires `requests_oauthlib` in order to work with google
calendar sync services
---
 pkgs/tools/misc/vdirsyncer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/vdirsyncer/default.nix b/pkgs/tools/misc/vdirsyncer/default.nix
index 731a194cc6a2..17798057ec3d 100644
--- a/pkgs/tools/misc/vdirsyncer/default.nix
+++ b/pkgs/tools/misc/vdirsyncer/default.nix
@@ -18,6 +18,7 @@ pythonPackages.buildPythonApplication rec {
     click click-log click-threading
     requests_toolbelt
     requests
+    requests_oauthlib # required for google oauth sync
     atomicwrites
   ];
 
