From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: don't install desktop file on darwin
Date: Tue, 16 Jan 2018 08:45:00 +0000
Message-ID: <33925.patch.266a65eaa9b0@nixpkgs.nixlore.dev>
In-Reply-To: <33925@nixpkgs.nixlore.dev>
References: <33925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33925/commits/266a65eaa9b0588f7ce0af43bfebf154a15b67b4
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvim.desktop doesn't exist on darwin so forcefully reading it fails.
---
 pkgs/applications/editors/neovim/wrapper.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 2acba83d00bb..e2218473d723 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -68,7 +68,9 @@ let
         --unset PYTHONPATH \
          ${optionalString withRuby '' --suffix PATH : ${rubyEnv}/bin --set GEM_HOME ${rubyEnv}/${rubyEnv.ruby.gemPath}'' }
 
-        # copy and patch the original neovim.destkop file
+      ''
+      + optionalString (!stdenv.isDarwin) ''
+        # copy and patch the original neovim.desktop file
         mkdir -p $out/share/applications
         substitute ${neovim}/share/applications/nvim.desktop $out/share/applications/nvim.desktop \
           --replace 'TryExec=nvim' "TryExec=$out/bin/nvim" \
