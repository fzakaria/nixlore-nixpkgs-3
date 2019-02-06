From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apvlv: fix build for poppler 0.73.0
Date: Wed, 06 Feb 2019 13:35:16 +0000
Message-ID: <55337.patch.29ba80c3d551@nixpkgs.nixlore.dev>
In-Reply-To: <55337@nixpkgs.nixlore.dev>
References: <55337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55337/commits/29ba80c3d55145110cbfe1392da56e4c693a9218
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Poppler was upgraded in [0] and therefore the build broke, as
poppler/goo/gtypes.h was moved into poppler/goo/gfile.h [1].

Upstream issue is [2].

[0] https://github.com/NixOS/nixpkgs/commit/7757e43fcb15f3b3e21187787edaad54614ec7e6
[1] https://gitlab.freedesktop.org/poppler/poppler/commit/ef3ef702bc3dc845731e43215400448c5324efd4
[2] https://github.com/naihe2010/apvlv/issues/28
---
 pkgs/applications/misc/apvlv/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/misc/apvlv/default.nix b/pkgs/applications/misc/apvlv/default.nix
index 2d9ea5e3574b..936320e445e7 100644
--- a/pkgs/applications/misc/apvlv/default.nix
+++ b/pkgs/applications/misc/apvlv/default.nix
@@ -43,6 +43,12 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  # poppler 0.73.0 moved functionality from gtypes.h into gfile.h
+  postPatch = ''
+    grep -rlF '#include "goo/gtypes.h"' | xargs sed -i 's|#include "goo/gtypes.h"|#include "goo/gfile.h"|g'
+    grep -rlF '#include <goo/gtypes.h>' | xargs sed -i 's|#include <goo/gtypes.h>|#include <goo/gfile.h>|g'
+  '';
+
   installPhase = ''
     # binary
     mkdir -p $out/bin
