From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] pythonPackages.eventlib: 0.2.4 -> 0.2.5
Date: Mon, 20 May 2019 17:00:32 +0000
Message-ID: <61756.patch.18d5885a512c@nixpkgs.nixlore.dev>
In-Reply-To: <61756@nixpkgs.nixlore.dev>
References: <61756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61756/commits/18d5885a512c56345b9e8a5a89b1184d30892463
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eventlib/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/eventlib/default.nix b/pkgs/development/python-modules/eventlib/default.nix
index 4f684612f184..09996becf49c 100644
--- a/pkgs/development/python-modules/eventlib/default.nix
+++ b/pkgs/development/python-modules/eventlib/default.nix
@@ -1,20 +1,21 @@
 { stdenv
+, fetchFromGitHub
 , buildPythonPackage
 , isPy3k
-, fetchdarcs
 , greenlet
 }:
 
 buildPythonPackage rec {
   pname = "python-eventlib";
-  version = "0.2.4";
+  version = "0.2.5";
   # Judging from SyntaxError
   disabled = isPy3k;
 
-  src = fetchdarcs {
-    url = "http://devel.ag-projects.com/repositories/${pname}";
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = pname;
     rev = "release-${version}";
-    sha256 = "1w1axsm6w9bl2smzxmyk4in1lsm8gk8ma6y183m83cpj66aqxg4z";
+    hash = "sha256-ZTQfar6Jf0pRQVR6OXR77Em8a4y2qsTu7ZZ1+EZfvEQ=";
   };
 
   propagatedBuildInputs = [ greenlet ];
