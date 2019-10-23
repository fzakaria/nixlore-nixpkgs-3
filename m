From: "Frank Doepper" <fd@taz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fdroidserver: fix gradlew-fdroid interpreter
Date: Wed, 23 Oct 2019 17:14:07 +0000
Message-ID: <71838.patch.4bf5dd0d3c0e@nixpkgs.nixlore.dev>
In-Reply-To: <71838@nixpkgs.nixlore.dev>
References: <71838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71838/commits/4bf5dd0d3c0ecb0af528dc3846ac71f3c3f296e0
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fdroidserver/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
index 2b96830b0022..1b0c44f57548 100644
--- a/pkgs/development/tools/fdroidserver/default.nix
+++ b/pkgs/development/tools/fdroidserver/default.nix
@@ -23,6 +23,7 @@ python.pkgs.buildPythonApplication rec {
     ${python.interpreter} setup.py compile_catalog
   '';
   postInstall = ''
+    patchShebangs gradlew-fdroid
     install -m 0755 gradlew-fdroid $out/bin
   '';
 
