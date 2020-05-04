From: "Ben Justus Bals" <benbals@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] squeak: do not use dynamicopenssl
Date: Mon, 04 May 2020 08:36:24 +0000
Message-ID: <86741.patch.7e6c0ca13e27@nixpkgs.nixlore.dev>
In-Reply-To: <86741@nixpkgs.nixlore.dev>
References: <86741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86741/commits/7e6c0ca13e2736c3d4df75f7ffc334f689c7f02a
X-GitHub-Login: BenBals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/squeak/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
index 1bfe09eb8910..10b28aa16575 100644
--- a/pkgs/development/compilers/squeak/default.nix
+++ b/pkgs/development/compilers/squeak/default.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
    find . -type f -exec sed -i -e 's/\/usr\/bin\/env/${lib.escape ["/"] coreutils.outPath}\/bin\/env/g' {} \;
    ./scripts/updateSCCSVersions
    cd build.linux64x64/squeak.cog.spur/build
+   sed -i -e 's/configure --without-npsqueak/configure --without-npsqueak --disable-dynamicopenssl/g' mvm
    printf "\n" | ./mvm
    make
   '';
