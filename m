From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/63] python3Packages.notifications-android-tv: modernize
Date: Mon, 28 Dec 2026 20:15:03 +0000
Message-ID: <608646.patch.30abc27c65d3@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/30abc27c65d30a512778f0b7e28e2e723f3583ac
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201503.sufQizJuPEU0hDg8kwwv3ZBSlW-u_gS_whcpHevJhls@z>

---
 .../python-modules/notifications-android-tv/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/notifications-android-tv/default.nix b/pkgs/development/python-modules/notifications-android-tv/default.nix
index 1d0fa948d574..ed163c4f6382 100644
--- a/pkgs/development/python-modules/notifications-android-tv/default.nix
+++ b/pkgs/development/python-modules/notifications-android-tv/default.nix
@@ -23,9 +23,9 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "httpx" ];
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [ httpx ];
+  dependencies = [ httpx ];
 
   pythonImportsCheck = [ "notifications_android_tv" ];
 
