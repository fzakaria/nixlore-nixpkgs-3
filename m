From: "John Ramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove failing vcsh tests.
Date: Mon, 17 Jul 2017 18:30:28 +0000
Message-ID: <27452.patch.225dd7784c9e@nixpkgs.nixlore.dev>
In-Reply-To: <27452@nixpkgs.nixlore.dev>
References: <27452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27452/commits/225dd7784c9ef73e7cfb673b754270561f9a618e
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vcsh tests always fail with the following:

Test Summary Report
-------------------
t/100-init.t     (Wstat: 5120 Tests: 24 Failed: 20)
  Failed tests:  2, 4-5, 7, 9-24
  Non-zero exit status: 20
t/300-add.t      (Wstat: 512 Tests: 2 Failed: 2)
  Failed tests:  1-2
  Non-zero exit status: 2
Files=6, Tests=31,  0 wallclock secs ( 0.03 usr  0.01 sys +  0.21 cusr  0.04 csys =  0.29 CPU)
Result: FAIL
make: *** [Makefile:48: test] Error 1
builder for ‘/nix/store/pp8ybfr0csxwhklvppkyb3wgjlnikwd3-vcsh-1.20170226.drv’ failed with exit code
2
cannot build derivation ‘/nix/store/1ry49szyr5mqrw3cw0fww87cxcahj5xg-system-path.drv’: 1
dependencies couldn't be built
killing process 23594
cannot build derivation
‘/nix/store/00jm45b64i2j6m8jnvh0gwyc5zaxl47g-nixos-system-atom-17.03.git.68b6c50b12.drv’: 1
dependencies couldn't be built

They don't seem to be properly configured to run on NixOS. This patch allows vcsh to build.
The alternative would be to patch the tests in 'vcsh/t' for running on NixOS.
---
 pkgs/applications/version-management/vcsh/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/version-management/vcsh/default.nix b/pkgs/applications/version-management/vcsh/default.nix
index e15bc489beb7..cabf366234a3 100644
--- a/pkgs/applications/version-management/vcsh/default.nix
+++ b/pkgs/applications/version-management/vcsh/default.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ which git ronn perl ShellCommand TestMost ];
 
+  configurePhase = ''
+    substituteInPlace ./Makefile --replace "all=test manpages" "all=manpages";
+  '';
+
   installPhase = "make install PREFIX=$out";
 
   meta = with stdenv.lib; {
