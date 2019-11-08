From: "Yury Bulka" <setthemfree@privacyrequired.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "mu: 1.2 -> 1.3.3"
Date: Fri, 08 Nov 2019 18:13:59 +0000
Message-ID: <73067.patch.b220d3e0df20@nixpkgs.nixlore.dev>
In-Reply-To: <73067@nixpkgs.nixlore.dev>
References: <73067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73067/commits/b220d3e0df2032f3973253deee88ad25c42ea008
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commits 53a536c69869e68b1101518a84cf89e3d91e25bc
and af931c172d19990cf538f063a956de3d505ecb42.

The repology.org info was incorrect, pulling in a development version
of mu as a release. The current (stable) release of mu is still 1.2:
https://github.com/djcb/mu/releases
---
 pkgs/tools/networking/mu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/mu/default.nix b/pkgs/tools/networking/mu/default.nix
index ad49c5e6c321..bd035e8f03cb 100644
--- a/pkgs/tools/networking/mu/default.nix
+++ b/pkgs/tools/networking/mu/default.nix
@@ -5,13 +5,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mu";
-  version = "1.3.5";
+  version = "1.2";
 
   src = fetchFromGitHub {
     owner  = "djcb";
     repo   = "mu";
     rev    = version;
-    sha256 = "1g7rhgp405v7q9xx44k6jn3py4v73a9qjwhai6l459wdywdz1n3n";
+    sha256 = "0yhjlj0z23jw3cf2wfnl98y8q6gikvmhkb8vdm87bd7jw0bdnrfz";
   };
 
   # test-utils coredumps so don't run those
