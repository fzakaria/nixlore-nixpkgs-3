From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tig: add zsh completion
Date: Thu, 12 Jul 2018 03:42:32 +0000
Message-ID: <43402.patch.a66a44186f75@nixpkgs.nixlore.dev>
In-Reply-To: <43402@nixpkgs.nixlore.dev>
References: <43402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43402/commits/a66a44186f75b94dfdb30af356bb1727102cd19b
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

along with contrib/vim.tigrc config in case users want to use it.
---
 .../version-management/git-and-tools/tig/default.nix           | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/version-management/git-and-tools/tig/default.nix b/pkgs/applications/version-management/git-and-tools/tig/default.nix
index 597429c0cc7a..7d08127b0efc 100644
--- a/pkgs/applications/version-management/git-and-tools/tig/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/tig/default.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation rec {
     make install-doc
     mkdir -p $out/etc/bash_completion.d/
     cp contrib/tig-completion.bash $out/etc/bash_completion.d/
+    mkdir -p $out/share/zsh/site-functions
+    cp contrib/tig-completion.zsh $out/share/zsh/site-functions/
+    cp contrib/vim.tigrc $out/etc/
 
     wrapProgram $out/bin/tig \
       --prefix PATH ':' "${git}/bin"
