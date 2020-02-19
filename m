From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.ansible-runner: skip failing test on Catalina
Date: Wed, 19 Feb 2020 00:51:12 +0000
Message-ID: <80484.patch.ecf6da97e6d3@nixpkgs.nixlore.dev>
In-Reply-To: <80484@nixpkgs.nixlore.dev>
References: <80484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80484/commits/ecf6da97e6d3614533c4bcead5984e5200947fcd
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Catalina replaced the director /home with a symbolic link to
/System/Volumes/Data/home and this test is looking for /home
explicitly.

I filed https://github.com/ansible/ansible-runner/issues/413 to get this fix upstream.
---
 pkgs/development/python-modules/ansible-runner/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansible-runner/default.nix b/pkgs/development/python-modules/ansible-runner/default.nix
index 62f95c3cefce..9794315854e7 100644
--- a/pkgs/development/python-modules/ansible-runner/default.nix
+++ b/pkgs/development/python-modules/ansible-runner/default.nix
@@ -6,6 +6,7 @@
 , python-daemon
 , pyyaml
 , six
+, stdenv
 , ansible
 , pytest
 , mock
@@ -30,8 +31,10 @@ buildPythonPackage rec {
     six
   ];
 
+  # test_process_isolation_settings is currently broken on Darwin Catalina
+  # https://github.com/ansible/ansible-runner/issues/413
   checkPhase = ''
-    HOME=$(mktemp -d) pytest --ignore test/unit/test_runner.py -k "not test_prepare"
+    HOME=$(mktemp -d) pytest --ignore test/unit/test_runner.py -k "not test_prepare${lib.optionalString stdenv.isDarwin " and not test_process_isolation_settings"}"
   '';
 
   meta = with lib; {
