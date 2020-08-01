From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sat, 01 Aug 2020 03:25:17 +0000
Message-ID: <75800.rc463915546@nixpkgs.nixlore.dev>
In-Reply-To: <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r463915546
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -4,16 +4,142 @@ with lib;
> [...]
> +
> +    networks = mkOption {
> +      default = {};
> +      example = {
> +        "karlsruhe.freifunk.net" = {};
> +        "secured".passphrase = "12345678";
> +        "network-with-psk".psk = "bf4c086e055e492373a0f59ff614f61fc2d597a56db94e17a165f9ef1d42c066";
> +      };

For examples to render on multiple lines you need to wrap it in a string and use `lib.literalExample`:
```nix
{
  example = lib.literalExample ''
    {
      "karlsruhe.freifunk.net" = {};
      # ...
    }
  '';
}
```
