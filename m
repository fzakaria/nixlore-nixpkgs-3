From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hue-cli: use bundlerApp
Date: Sat, 04 May 2019 13:14:45 +0000
Message-ID: <60504.rc280981360@nixpkgs.nixlore.dev>
In-Reply-To: <60504.patch.20a19eb202a6@nixpkgs.nixlore.dev>
References: <60504@nixpkgs.nixlore.dev> <60504.patch.20a19eb202a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60504#discussion_r280981360
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hue-cli/default.nix b/pkgs/tools/networking/hue-cli/default.nix
> @@ -1,10 +1,15 @@
> [...]
> +bundlerApp {
> +  pname = "hue-cli";
>    gemdir = ./.;
> -  gemset = ./gemset.nix;
> +  exes = [ "hue" ];
> +
> +  meta = with lib; {
> +    description = "Command line interface for controlling Philips Hue system's lights and bridge.";

```suggestion
    description = "Command line interface for controlling Philips Hue system's lights and bridge";
```

> Don’t include a period at the end.

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
