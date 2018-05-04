From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/environment: make default shell aliases overridable
Date: Fri, 04 May 2018 20:19:39 +0000
Message-ID: <28072.rc186206378@nixpkgs.nixlore.dev>
In-Reply-To: <28072.patch.d0511d242889@nixpkgs.nixlore.dev>
References: <28072@nixpkgs.nixlore.dev> <28072.patch.d0511d242889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28072#discussion_r186206378
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -107,14 +107,28 @@ in
> [...]
> +        environment.shellAliases = {
> +          gst = "git status";
> +        } // options.environment.shellAliases.default;
> +        `
> +        </para></note>
>        '';
> -      type = types.attrs; # types.attrsOf types.stringOrPath;
> +      type = types.attrs;

This should use `types.attrsOf types.str` or something slightly less restrictive if necessary. That will make merges work like expected and I think also enables using `mkDefault` for attributes, like this:

```nix
{
    environment.shellAliases =
      { ls = mkDefault "ls --color=tty";
        ll = mkDefault "ls -l";
        l  = mkDefault "ls -alh";
      };
}
```
