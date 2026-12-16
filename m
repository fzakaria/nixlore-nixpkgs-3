From: "Sergio Idarraga Aguirre" <sergioidarraga2110@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nix-nvim: init at 0-unstable-2026-12-15
Date: Wed, 16 Dec 2026 14:18:48 +0000
Message-ID: <603214.patch.4480241e63fe@nixpkgs.nixlore.dev>
In-Reply-To: <603214@nixpkgs.nixlore.dev>
References: <603214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603214/commits/4480241e63fe7ef23dc6a5a9ca874a86e61e3144
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sergioia-dev/nix.nvim

Assisted-by: pi (deepseek-flash)
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index f08971b4bfee..daed5941b3f3 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -12339,6 +12339,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  nix-nvim = buildVimPlugin {
+    pname = "nix.nvim";
+    version = "0-unstable-2026-12-15";
+    src = fetchFromGitHub {
+      owner = "sergioia-dev";
+      repo = "nix.nvim";
+      rev = "6a1ebe8577025b2b39f3b2b4689762e2f8989614";
+      hash = "sha256-369ot1QNUMRxr7jYKXTKqmshTnADCZzMQpioX0dj8Qk=";
+    };
+    meta.homepage = "https://github.com/sergioia-dev/nix.nvim/";
+    meta.license = getLicenseFromSpdxId "MPL-2.0";
+    meta.hydraPlatforms = [ ];
+  };
+
   nlsp-settings-nvim = buildVimPlugin {
     pname = "nlsp-settings.nvim";
     version = "0-unstable-2026-11-02";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index def5d8e6517c..de4592ef4ed0 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -879,6 +879,7 @@ https://github.com/EdenEast/nightfox.nvim/,,
 https://github.com/Alexis12119/nightly.nvim/,,
 https://github.com/zah/nim.vim/,,
 https://github.com/figsoda/nix-develop.nvim/,,
+https://github.com/sergioia-dev/nix.nvim/,,
 https://github.com/tamago324/nlsp-settings.nvim/,,
 https://github.com/mcchrish/nnn.vim/,,
 https://github.com/aktersnurra/no-clown-fiesta.nvim/,,
