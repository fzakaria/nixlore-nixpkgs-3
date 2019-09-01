From: =?utf-8?q?Marcial_Gai=C3=9Fert?= <gaisseml@studi.informatik.uni-stuttgart.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] caffeine-ng: do not run tests
Date: Sun, 01 Sep 2019 18:38:10 +0000
Message-ID: <67894.patch.fc78d8e0a7b6@nixpkgs.nixlore.dev>
In-Reply-To: <67894@nixpkgs.nixlore.dev>
References: <67894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67894/commits/fc78d8e0a7b6bbb4425f14661c780799148434b8
X-GitHub-Login: marzipankaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no tests anyway. Not finding the tests results in build
failures if using Python 3.
---
 pkgs/tools/X11/caffeine-ng/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/X11/caffeine-ng/default.nix b/pkgs/tools/X11/caffeine-ng/default.nix
index 57f32ed82250..93f180df52be 100644
--- a/pkgs/tools/X11/caffeine-ng/default.nix
+++ b/pkgs/tools/X11/caffeine-ng/default.nix
@@ -18,6 +18,8 @@ pythonPackages.buildPythonApplication rec {
     setproctitle setuptools setuptools_scm wheel
   ];
 
+  doCheck = false; # There are no tests.
+
   postBuild = ''
     mkdir -p $out/share
     cp -r share $out/
