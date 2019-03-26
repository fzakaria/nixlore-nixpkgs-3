From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.sudo.extraRules doesn't work correctly
Date: Tue, 26 Mar 2019 18:12:18 +0000
Message-ID: <58276.c476780412@nixpkgs.nixlore.dev>
In-Reply-To: <58276@nixpkgs.nixlore.dev>
References: <58276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58276#issuecomment-476780412
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking a stab at fixing this myself.  
Looking at the expressions for how `security.sudo.extraRules` is evaluated in `nixos/modules/security/sudo.nix`, you can see here that it's used to generate the `%wheel	ALL=(ALL:ALL)	SETENV: ALL` line.  

I believe, if there's a means of ensuring the `%wheel	ALL=(ALL:ALL)	SETENV: ALL` rule results first, before any user defined `extraRules`, this should solve it. But, I'm not sure how/if we can do that :thinking: 

```nix
    security.sudo.extraRules = [
      { groups = [ "wheel" ];
        commands = [ { command = "ALL"; options = (if cfg.wheelNeedsPassword then [ "SETENV" ] else [ "NOPASSWD" "SETENV" ]); } ];
      }
    ];

    security.sudo.configFile =
      ''
        # Don't edit this file. Set the NixOS options ‘security.sudo.configFile’
        # or ‘security.sudo.extraRules’ instead.

        # Keep SSH_AUTH_SOCK so that pam_ssh_agent_auth.so can do its magic.
        Defaults env_keep+=SSH_AUTH_SOCK

        # "root" is allowed to do anything.
        root        ALL=(ALL:ALL) SETENV: ALL

        # extraRules
        ${concatStringsSep "\n" (
          lists.flatten (
            map (
              rule: if (length rule.commands != 0) then [
                (map (user: "${toUserString user}	${rule.host}=(${rule.runAs})	${toCommandsString rule.commands}") rule.users)
                (map (group: "${toGroupString group}	${rule.host}=(${rule.runAs})	${toCommandsString rule.commands}") rule.groups)
              ] else []
            ) cfg.extraRules
          )
        )}

        ${cfg.extraConfig}
      '';
```
