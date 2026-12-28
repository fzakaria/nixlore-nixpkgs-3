From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/36] home-assistant: fix notifications-android-tv override
Date: Mon, 28 Dec 2026 20:15:04 +0000
Message-ID: <608646.patch.c2a09bbb801a@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/c2a09bbb801a0d7be9e12765f41cd9eefbeb7f67
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201504.8Wm99mnbuVTuo0kczm2GcGeOwtR_ms1bnO9WqM2UOkM@z>

---
 pkgs/servers/home-assistant/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index e7e1dc5ce353..dbbf07a5ff96 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -74,11 +74,12 @@ let
           hash = "sha256-adkcUuPl0jdJjkBINCTW4Kmc16C/HzL+jaRZB/Qr09A=";
         };
 
-        nativeBuildInputs = with self; [
+        build-system = with self; [
+          packaging
           setuptools
         ];
 
-        propagatedBuildInputs = with self; [
+        dependencies = with self; [
           requests
         ];
 
