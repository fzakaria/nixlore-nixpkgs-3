From: "Ben Creasy" <bcreasy@brightidea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-utils: update plugin generation instruction
Date: Thu, 03 May 2018 05:05:25 +0000
Message-ID: <39906.patch.d98146985cab@nixpkgs.nixlore.dev>
In-Reply-To: <39906@nixpkgs.nixlore.dev>
References: <39906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39906/commits/d98146985cab9756e39cc5eeec5503175f9ba644
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the pager is a problem but in general fetching
all these plugins is inefficient for the general case.
---
 pkgs/misc/vim-plugins/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 0134d5fae48a..163a1a986760 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -21,7 +21,9 @@ in
 # TL;DR
 # Add your plugin to ./vim-plugin-names
 # Regenerate via `nix-shell -I nixpkgs=/path/to/your/local/fork -p vimPlugins.pluginnames2nix --command "vim-plugin-names-to-nix +'w result' +qall"`
-# Copy the generated expression(s) into this file.
+# Note: pluginnames2nix will fetch any plugins in the file; to speed up the process,
+#       update ./vim-plugin-names to contain only plugins which need generation
+# Copy the generated expression(s) into this file from the ./result file.
 # If plugin is complicated then make changes to ./vim2nix/additional-nix-code
 
 # This attrs contains two sections:
