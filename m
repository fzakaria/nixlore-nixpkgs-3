From: "Jiri Danek" <jdanek@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zim: fix #21270 (double call of wrapPythonPrograms)
Date: Mon, 19 Dec 2016 10:07:53 +0000
Message-ID: <21280.patch.ada478a2187d@nixpkgs.nixlore.dev>
In-Reply-To: <21280@nixpkgs.nixlore.dev>
References: <21280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21280/commits/ada478a2187d4f9b226a43a2d61633326ea5b740
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #21270
---
 pkgs/applications/office/zim/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/office/zim/default.nix b/pkgs/applications/office/zim/default.nix
index cda8fc63a127..93f51ce3f8b2 100644
--- a/pkgs/applications/office/zim/default.nix
+++ b/pkgs/applications/office/zim/default.nix
@@ -31,7 +31,6 @@ pythonPackages.buildPythonApplication rec {
   '';
 
   postFixup = ''
-    wrapPythonPrograms
     substituteInPlace $out/bin/.zim-wrapped \
     --replace "sys.argv[0] = 'zim'" "sys.argv[0] = '$out/bin/zim'"
   '';
