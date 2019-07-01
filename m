From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Mon, 01 Jul 2019 21:33:36 +0000
Message-ID: <63589.rc299226048@nixpkgs.nixlore.dev>
In-Reply-To: <63589.patch.fa7701925048@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.patch.fa7701925048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r299226048
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,155 @@
> [...]
> +in {
> +  options = {
> +    services.mautrix-telegram = {
> +      enable = mkEnableOption "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge";
> +
> +      config = mkOption rec {
> +        type = types.attrs;
> +        apply = recursiveUpdate default;

No need to put this in `apply`, you can instead set the defaults by doing
```
{
  config.services.mautrix-telegram.config = {
    appservice = {
      database = "sqlite:///${dataDir}/mautrix-telegram.db";
      hostname = mkDefault "0.0.0.0";
      # ...
    };
  };
}
```

This makes merging values work correctly and allows a lot more control over what should be defaulted and how. The downside is that such defaults aren't visible in the docs, but this should be fixed in the module system eventually.

See also [this section](https://github.com/Infinisil/rfcs/blob/config-option/rfcs/0042-config-option.md#defaults) which talks about when to use `mkDefault` or not, from [my RFC](https://github.com/NixOS/rfcs/pull/42) about such NixOS options. That section also recommends making the default as minimal as possible to get a working service, which I recommend you do here too (if you haven't already).
