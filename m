From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Sat, 20 Jul 2019 00:34:03 +0000
Message-ID: <64962.rc305559587@nixpkgs.nixlore.dev>
In-Reply-To: <64962.rc305224672@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev> <64962.rc305224672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305559587
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
> @@ -6,32 +6,22 @@
> [...]
> -  ];
> -
>    checkInputs = [
>      pytest
>      mock
> -#     Disable pytest_xdist tests for now, because our version seems to be too new.
> -#     pytest_xdist
> +    pytest_xdist

I managed to fix with the following commit:
```patch
commit f47e8c722c6b33c792b333c053da391b1fee588e
Author: Wael M. Nasreddine <wael.nasreddine@gmail.com>
Date:   Fri Jul 19 17:01:32 2019 -0700

    pythonPackages.sqlalchemy: remove pytest_xdist and fix the tests

diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index 6a5075154fa..e67ae99560d 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -6,7 +6,6 @@
 , mock
 , isPy3k
 , pysqlite
-, pytest_xdist
 }:
 
 buildPythonPackage rec {
@@ -21,11 +20,14 @@ buildPythonPackage rec {
   checkInputs = [
     pytest
     mock
-    pytest_xdist
   ] ++ lib.optional (!isPy3k) pysqlite;
 
+  postInstall = ''
+    sed -e 's:--max-worker-restart=5::g' -i setup.cfg
+  '';
+
   checkPhase = ''
-    py.test -k "not test_round_trip_direct_type_affinity"
+    pytest test
   '';
 
   meta = with lib; {
```
@FRidh is this worth it for removing pytest_xdist?
