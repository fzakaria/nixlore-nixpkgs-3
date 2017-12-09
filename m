From: "toogley" <toogley@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] neovim: fix typo spotted by @teto
Date: Sat, 09 Dec 2017 12:11:36 +0000
Message-ID: <32509.patch.1abd35d3ca51@nixpkgs.nixlore.dev>
In-Reply-To: <32509@nixpkgs.nixlore.dev>
References: <32509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32509/commits/1abd35d3ca5112b8b4a52db3cd1d611159eb0a56
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index c9654ff8cba8..c413d1d1a992 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -143,7 +143,7 @@ let
       ln -s ${pythonEnv}/bin/python $out/bin/nvim-python
     '' + optionalString withPython3 ''
       ln -s ${python3Env}/bin/python3 $out/bin/nvim-python3
-    '' + optionalString withPython3 ''
+    '' + optionalString withRuby ''
       ln -s ${rubyEnv}/bin/neovim-ruby-host $out/bin/nvim-ruby
     '' + optionalString withPyGUI ''
       makeWrapper "${pythonEnv}/bin/pynvim" "$out/bin/pynvim" \
