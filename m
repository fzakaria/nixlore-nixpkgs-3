From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ansible: Fix use of connection plugins
Date: Thu, 31 Oct 2019 14:56:27 +0000
Message-ID: <72370.patch.926fd7a02749@nixpkgs.nixlore.dev>
In-Reply-To: <72370@nixpkgs.nixlore.dev>
References: <72370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72370/commits/926fd7a02749d0c1f935dff907eec6d5716c5903
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ansible tries to execute the ansible-connection script as a python
script from within it's task executor. This does not work when it is
encapsulated in a shell script. Therefore remove the call to the python
interpreter and use the wrapped version directly.

Fixes #71342
---
 pkgs/development/python-modules/ansible/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
index fcc984faf8c2..6730edf4ed0a 100644
--- a/pkgs/development/python-modules/ansible/default.nix
+++ b/pkgs/development/python-modules/ansible/default.nix
@@ -29,6 +29,10 @@ buildPythonPackage rec {
 
   prePatch = ''
     sed -i "s,/usr/,$out," lib/ansible/constants.py
+
+    # ansible-connection is wrapped, so make sure it's not passed
+    # through the python interpreter.
+    sed -i "s/\[python, /[/" lib/ansible/executor/task_executor.py
   '';
 
   postInstall = ''
