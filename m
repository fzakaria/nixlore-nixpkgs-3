From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/44] Use buildpackages for nix and nix-prefetch-scripts
Date: Wed, 21 Nov 2018 06:56:07 +0000
Message-ID: <50869.patch.5666ec858ebe@nixpkgs.nixlore.dev>
In-Reply-To: <50869@nixpkgs.nixlore.dev>
References: <50869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50869/commits/5666ec858ebe4bc806de40912b91d21a3aba73c0
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66bdda119d0b..7cdb5bdcf41d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -940,8 +940,8 @@ with pkgs;
       install -D $out/bin/${drv.pname} $exe
       rm -rf $out/{bin,lib,share}
       makeWrapper $exe $out/bin/${drv.pname} \
-        --prefix PATH ":" "${nix}/bin" \
-        --prefix PATH ":" "${nix-prefetch-scripts}/bin"
+        --prefix PATH ":" "${buildPackages.nix}/bin" \
+        --prefix PATH ":" "${buildPackages.nix-prefetch-scripts}/bin"
       mkdir -p $out/share/{bash-completion/completions,zsh/vendor-completions,fish/completions}
       $exe --bash-completion-script $exe >$out/share/bash-completion/completions/${drv.pname}
       $exe --zsh-completion-script $exe >$out/share/zsh/vendor-completions/_${drv.pname}
