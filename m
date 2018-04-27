From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.opentimestamps: 0.2.1 -> 0.3.0
Date: Fri, 27 Apr 2018 11:12:50 +0000
Message-ID: <39599.patch.5c7b7c360be8@nixpkgs.nixlore.dev>
In-Reply-To: <39599@nixpkgs.nixlore.dev>
References: <39599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39599/commits/5c7b7c360be8083cfcc57f7e377b01d8135f32c2
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opentimestamps/default.nix          | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/opentimestamps/default.nix b/pkgs/development/python-modules/opentimestamps/default.nix
index 1271a46f047d..370378f097a4 100644
--- a/pkgs/development/python-modules/opentimestamps/default.nix
+++ b/pkgs/development/python-modules/opentimestamps/default.nix
@@ -2,15 +2,17 @@
 , bitcoinlib, GitPython, pysha3 }:
 
 buildPythonPackage rec {
-  name = "opentimestamps-${version}";
-  version = "0.2.1";
+  pname = "opentimestamps";
+  version = "0.3.0";
   disabled = (!isPy3k);
 
+  # We can't use the pypi source because it doesn't include README.md which is
+  # needed in setup.py
   src = fetchFromGitHub {
     owner = "opentimestamps";
     repo = "python-opentimestamps";
-    rev = "python-opentimestamps-v0.2.1";
-    sha256 = "1cilv1ls9mdqk8zriqfkz7xcl8i1ncm0f89n4c8k4s82kf5y56rm";
+    rev = "python-opentimestamps-v${version}";
+    sha256 = "1i843mbz4h9vqc3y2x09ix6bv9wc0gzq36zhbnmf5by08iaiydks";
   };
 
   # Remove a failing test which expects the test source file to reside in the
