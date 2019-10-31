From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ansible: Some cleanups
Date: Thu, 31 Oct 2019 14:56:29 +0000
Message-ID: <72370.patch.d61c571a2f28@nixpkgs.nixlore.dev>
In-Reply-To: <72370@nixpkgs.nixlore.dev>
References: <72370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72370/commits/d61c571a2f280c8f70dc96b7aa7603734a6fb9a3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- boto was dropped from propagatedBuildInputs in 4af94d0f
- lib/ansible/constants.py does not have "/usr" anywhere in v2.4..v2.9
---
 pkgs/development/python-modules/ansible/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
index 49993b0aaa7c..74775cf756ff 100644
--- a/pkgs/development/python-modules/ansible/default.nix
+++ b/pkgs/development/python-modules/ansible/default.nix
@@ -6,7 +6,6 @@
 , jinja2
 , pyyaml
 , httplib2
-, boto
 , six
 , netaddr
 , dnspython
@@ -29,8 +28,6 @@ buildPythonPackage rec {
   };
 
   prePatch = ''
-    sed -i "s,/usr/,$out," lib/ansible/constants.py
-
     # ansible-connection is wrapped, so make sure it's not passed
     # through the python interpreter.
     sed -i "s/\[python, /[/" lib/ansible/executor/task_executor.py
