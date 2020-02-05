From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] expect: remove hack for aarch64 build
Date: Wed, 05 Feb 2020 21:11:35 +0000
Message-ID: <79293.patch.9646fafc5d18@nixpkgs.nixlore.dev>
In-Reply-To: <79293@nixpkgs.nixlore.dev>
References: <79293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79293/commits/9646fafc5d182d01288b179115aa43c3d9c2931c
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I missed something or the issue got fixed later, but it's
not needed anymore to pass a `--build` flag to the configure script on
aarch64.

The autoreconfHooks are still needed for expect and bzip2.
---
 pkgs/tools/misc/expect/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
index f43309196349..4a6f62f995ba 100644
--- a/pkgs/tools/misc/expect/default.nix
+++ b/pkgs/tools/misc/expect/default.nix
@@ -22,12 +22,7 @@ stdenv.mkDerivation rec {
     "--with-tcl=${tcl}/lib"
     "--with-tclinclude=${tcl}/include"
     "--exec-prefix=\${out}"
-  ] ++ (stdenv.lib.optionals stdenv.isAarch64 [
-    # FIXME(ma27) not entirely sure why this breaks now,
-    # we should at least find the cause before merging the glibc 2.30
-    # update.
-    "--build=aarch64-unknown-linux-gnu"
-  ]);
+  ];
 
   postInstall = ''
     for i in $out/bin/*; do
