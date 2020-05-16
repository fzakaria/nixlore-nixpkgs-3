From: "Andrew DeFilippo" <0palescent@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neovim: expose the neovim-unwrapped manpage
Date: Sat, 16 May 2020 07:18:11 +0000
Message-ID: <87929.patch.67c6f2f700f7@nixpkgs.nixlore.dev>
In-Reply-To: <87929@nixpkgs.nixlore.dev>
References: <87929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87929/commits/67c6f2f700f782fa43051715b980058c28459cec
X-GitHub-Login: 0paIescent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/wrapper.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index c7d5f7649783..64c6ed538979 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -81,6 +81,10 @@ let
         substitute ${neovim}/share/applications/nvim.desktop $out/share/applications/nvim.desktop \
           --replace 'TryExec=nvim' "TryExec=$out/bin/nvim" \
           --replace 'Name=Neovim' 'Name=WrappedNeovim'
+
+        # expose the manpage from neovim-unwrapped
+        mkdir -p $out/share/man/man1
+        ln -s ${neovim}/share/man/man1/nvim.1.gz $out/share/man/man1/nvim.1.gz
       ''
       + optionalString withPython ''
         makeWrapper ${pythonEnv}/bin/python $out/bin/nvim-python --unset PYTHONPATH
