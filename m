From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scons: Fix a wrapping issue which overrides your PATH
Date: Thu, 09 May 2019 21:19:41 +0000
Message-ID: <61213.patch.5f82afc0615f@nixpkgs.nixlore.dev>
In-Reply-To: <61213@nixpkgs.nixlore.dev>
References: <61213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61213/commits/5f82afc0615ffa511baef20df2e2f5cee2fbffc1
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following situation:
If your PATH contains a python.withPackages interpreter and as part of
your SConstruct build you want to launch a python script in a
subprocess, which should run with '#!/usr/bin/env python', then it would
be problematic to have scons wrapped with an additional PATH pointing to
a different python interpreter. None of your withPackages-packages would
be importable.
---
 pkgs/development/tools/build-managers/scons/common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/build-managers/scons/common.nix b/pkgs/development/tools/build-managers/scons/common.nix
index 740d04d853f7..3e239069a3c8 100644
--- a/pkgs/development/tools/build-managers/scons/common.nix
+++ b/pkgs/development/tools/build-managers/scons/common.nix
@@ -16,6 +16,13 @@ in python2Packages.buildPythonApplication {
 
   setupHook = ./setup-hook.sh;
 
+  # If your PATH contains a python.withPackages interpreter and as part of your
+  # SConstruct build you want to launch a python script in a subprocess, which
+  # should run with '#!/usr/bin/env python', then it would be problematic to have
+  # scons wrapped with an additional PATH pointing to a different python
+  # interpreter. None of your withPackages-packages would be importable.
+  dontWrapPythonPrograms = true;
+
   meta = with stdenv.lib; {
     homepage = http://scons.org/;
     description = "An improved, cross-platform substitute for Make";
