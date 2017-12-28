From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] programs.zsh.ohMyZsh: add `cacheDir` option
Date: Thu, 28 Dec 2017 22:33:17 +0000
Message-ID: <33150.patch.924860d4fd1f@nixpkgs.nixlore.dev>
In-Reply-To: <33150@nixpkgs.nixlore.dev>
References: <33150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33150/commits/924860d4fd1f570df3063b1220da716e9379bb59
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default cache directory set by oh-my-zsh is $ohMyZsh/cache which
lives in the Nix store in our case. This causes issues with several
completion plugins provided by oh-my-zsh:

```
λ ma27 [~] → systemctl show <TAB>
_store_cache:46: read-only file system: /nix/store/xgc17vs8as4m793kb6ss89a3d4pz7x9d-oh-my-zsh-2017-09-24/share/oh-my-zsh/cache/SYS_ALL_UNITS
_store_cache:46: read-only file system: /nix/store/xgc17vs8as4m793kb6ss89a3d4pz7x9d-oh-my-zsh-2017-09-24/share/oh-my-zsh/cache/SYS_REALLY_ALL_UNITS
```

The entire change can be tested using a VM declaration like this:

```
{
  ohmyzsh = {
    users.extraUsers.vm = {
      password = "vm";
      isNormalUser = true;
    };
    programs.zsh.enable = true;
    programs.zsh.ohMyZsh.enable = true;
    programs.zsh.ohMyZsh.theme = "lambda";
    programs.zsh.ohMyZsh.cacheDir = "$HOME/.cache/ohMyZsh";
  };
}
```
---
 nixos/modules/programs/zsh/oh-my-zsh.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/programs/zsh/oh-my-zsh.nix b/nixos/modules/programs/zsh/oh-my-zsh.nix
index 9077643c4440..5d3ac50d63c6 100644
--- a/nixos/modules/programs/zsh/oh-my-zsh.nix
+++ b/nixos/modules/programs/zsh/oh-my-zsh.nix
@@ -48,6 +48,15 @@ in
             Name of the theme to be used by oh-my-zsh.
           '';
         };
+
+        cacheDir = mkOption {
+          default = null;
+          type = types.str;
+          description = ''
+            Cache directory to be used by `oh-my-zsh`.
+            Default is /nix/store/<oh-my-zsh>/cache.
+          '';
+        };
       };
     };
 
@@ -74,6 +83,13 @@ in
           "ZSH_THEME=\"${cfg.theme}\""
         }
 
+        ${optionalString (cfg.cacheDir != null) ''
+          if [[ ! -d "${cfg.cacheDir}" ]]; then
+            mkdir -p "${cfg.cacheDir}"
+          fi
+          ZSH_CACHE_DIR=${cfg.cacheDir}
+        ''}
+
         source $ZSH/oh-my-zsh.sh
       '';
     };
