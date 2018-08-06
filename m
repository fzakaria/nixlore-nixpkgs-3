From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Mon, 06 Aug 2018 17:30:17 +0000
Message-ID: <33219.c410787064@nixpkgs.nixlore.dev>
In-Reply-To: <33219@nixpkgs.nixlore.dev>
References: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-410787064
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: this won't work :(

I'm guessing we should use a commonly named guard for the stuff all the shells share, ie. `system.build.setEnvironment`. So something like this should probably do the trick
```diff
modified   nixos/modules/config/shells-environment.nix
@@ -164,12 +164,16 @@ in
 
     system.build.setEnvironment = pkgs.writeText "set-environment"
        ''
-         ${exportedEnvVars}
+         if [ -z "$__NIX_SET_ENVIRONMENT_SOURCED" ]; then
+           export $__NIX_SET_ENVIRONMENT_SOURCED=1
 
-         ${cfg.extraInit}
+           ${exportedEnvVars}
 
-         # ~/bin if it exists overrides other bin directories.
-         export PATH="$HOME/bin:$PATH"
+           ${cfg.extraInit}
+
+           # ~/bin if it exists overrides other bin directories.
+           export PATH="$HOME/bin:$PATH"
+         fi
        '';
 
     system.activationScripts.binsh = stringAfter [ "stdio" ]
```
