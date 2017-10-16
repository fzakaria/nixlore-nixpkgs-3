From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vagrant: Adds bash-completion to the proper folder.
Date: Mon, 16 Oct 2017 21:03:28 +0000
Message-ID: <30482.patch.3f1b3b27ed02@nixpkgs.nixlore.dev>
In-Reply-To: <30482@nixpkgs.nixlore.dev>
References: <30482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30482/commits/3f1b3b27ed02874231a1f71f64bf1e6d741df3d3
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vagrant/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
index c61d521ecabc..40de6d8e65b5 100644
--- a/pkgs/development/tools/vagrant/default.nix
+++ b/pkgs/development/tools/vagrant/default.nix
@@ -126,6 +126,10 @@ in stdenv.mkDerivation rec {
     cp -r usr/bin "$out"
     wrapProgram "$out/bin/vagrant" --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ libxml2 libxslt ]}" \
                                    --prefix LD_LIBRARY_PATH : "$out/opt/vagrant/embedded/lib"
+
+    mkdir -p "$out/share/bash-completion/completions/"
+    cp "opt/vagrant/embedded/gems/gems/vagrant-$version/contrib/bash/completion.sh" \
+      "$out/share/bash-completion/completions/vagrant"
   '';
 
   preFixup = ''
