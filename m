From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vagrant: slightly simplify completion installation
Date: Mon, 16 Oct 2017 21:03:29 +0000
Message-ID: <30482.patch.86daca039d31@nixpkgs.nixlore.dev>
In-Reply-To: <30482@nixpkgs.nixlore.dev>
References: <30482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30482/commits/86daca039d310d14b4ff3eebb82b3fe4481cc64c
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vagrant/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
index 40de6d8e65b5..d37873aaaf31 100644
--- a/pkgs/development/tools/vagrant/default.nix
+++ b/pkgs/development/tools/vagrant/default.nix
@@ -127,8 +127,7 @@ in stdenv.mkDerivation rec {
     wrapProgram "$out/bin/vagrant" --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ libxml2 libxslt ]}" \
                                    --prefix LD_LIBRARY_PATH : "$out/opt/vagrant/embedded/lib"
 
-    mkdir -p "$out/share/bash-completion/completions/"
-    cp "opt/vagrant/embedded/gems/gems/vagrant-$version/contrib/bash/completion.sh" \
+    install -D "opt/vagrant/embedded/gems/gems/vagrant-$version/contrib/bash/completion.sh" \
       "$out/share/bash-completion/completions/vagrant"
   '';
 
