From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: add extraConfig option
Date: Tue, 08 Jan 2019 04:10:24 +0000
Message-ID: <53502.rc245872774@nixpkgs.nixlore.dev>
In-Reply-To: <53502.patch.99a5ef733efe@nixpkgs.nixlore.dev>
References: <53502@nixpkgs.nixlore.dev> <53502.patch.99a5ef733efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53502#discussion_r245872774
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
> @@ -91,6 +89,16 @@ in
>          '';
>        };
>  
> +      extraConfig = mkOption {

My recommendation is to have a generic `config` option for the *whole* config. The type of it should be representative of json (I'll help with that if you have trouble) (ideally you should add this type in `lib/types.nix` for future uses). Then instead of setting the opaque options above (line 47), we can use
```
{
  options = ...;
  config = {
    services.cjdns.config = {
      admin = {
        bind = cfg.admin.bind;
        password = "@CJDNS_ADMIN_PASSWORD@";
      };
    };
  };
}
```
This has the benefits of:
- Allowing users to overwrite default config values with `mkDefault` and `mkForce`.
- Having proper merging behaviour (in the current implementation, values set in `extraConfig` would silently overwrite fixed options). Use of `mkDefault` is recommended in this implementation for some settings.
- Allows the user to view the full config by evaluating this option: `nix-instantiate --eval '<nixpkgs/nixos>' -A config.services.cjdns.config --strict`
