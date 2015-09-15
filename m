From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-packages inginious: does not need multiprocessing package
Date: Tue, 15 Sep 2015 11:28:10 +0000
Message-ID: <9873.patch.ca769a679a21@nixpkgs.nixlore.dev>
In-Reply-To: <9873@nixpkgs.nixlore.dev>
References: <9873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9873/commits/ca769a679a21c3bef366eab6447995887e47d80e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inginious does not actually need the multiprocessing.
---
 pkgs/top-level/python-packages.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 734cce373650..a3458d522e42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7128,7 +7128,7 @@ let
 
     propagatedBuildInputs = with self; [
       requests2 # Needs to be first;
-      cgroup-utils docker-custom docutils lti multiprocessing pygments pymongo
+      cgroup-utils docker-custom docutils lti pygments pymongo
       pyyaml rpyc selenium sh simpleldap tidylib virtual-display web
       websocket_client
     ];
@@ -7138,6 +7138,12 @@ let
       md5 = "40474dd6b6d4fc26e47a1d9c77bcf943";
     };
 
+    # Remove multiprocessing
+    # https://github.com/UCL-INGI/INGInious/issues/73
+    patchPhase = ''
+      sed -i '34d' setup.py
+    '';
+
     meta = {
       description = "An intelligent grader that allows secured and automated testing of code made by students.";
       homepage = "https://github.com/UCL-INGI/INGInious";
