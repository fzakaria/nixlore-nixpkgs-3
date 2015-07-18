From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:54:46 +0000
Message-ID: <8881.patch.67090e20c23b@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/67090e20c23b648be5021efbbe60097f8b1b9dc9
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/ccache/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
index 0762d175e89d..20ee38e6d725 100644
--- a/pkgs/development/tools/misc/ccache/default.nix
+++ b/pkgs/development/tools/misc/ccache/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
         mkdir -p $out/bin
         if [ -x "${gcc.cc}/bin/gcc" ]; then
           cat > $out/bin/gcc << EOF
-          #!/bin/sh
+          #! ${stdenv.shell}
           ${extraConfig}
           exec ${ccache}/bin/ccache ${gcc.cc}/bin/gcc "\$@"
         EOF
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
         fi
         if [ -x "${gcc.cc}/bin/g++" ]; then
           cat > $out/bin/g++ << EOF
-          #!/bin/sh
+          #! ${stdenv.shell}
           ${extraConfig}
           exec ${ccache}/bin/ccache ${gcc.cc}/bin/g++ "\$@"
         EOF
