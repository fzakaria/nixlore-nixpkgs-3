From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Use buildpackages for nix and nix-prefetch-scripts
Date: Thu, 17 May 2018 06:51:48 +0000
Message-ID: <40636.patch.9b656a1fbd66@nixpkgs.nixlore.dev>
In-Reply-To: <40636@nixpkgs.nixlore.dev>
References: <40636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40636/commits/9b656a1fbd6676ea2c1c00b54527e9b25aa7c55b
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
