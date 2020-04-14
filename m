From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Tue, 14 Apr 2020 16:24:00 +0000
Message-ID: <83104.rc408269058@nixpkgs.nixlore.dev>
In-Reply-To: <83104.patch.5395397fd6ab@nixpkgs.nixlore.dev>
References: <83104@nixpkgs.nixlore.dev> <83104.patch.5395397fd6ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83104#discussion_r408269058
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -192,50 +192,136 @@ in
> [...]
> +                Note that there is no fixed set of features. To avoid
> +                misconfiguration, this option only accepts a set of typical
> +                values.
> +                Please use the <varname>mandatoryExtraFeatures</varname> option
> +                for mandatory custom features.
> +              '';
> +            };
> +            mandatoryExtraFeatures = mkOption {

I think in general these options are rather sub-optimally laid out. E.g. currently you do
```nix
{
  buildMachines = [ {
    hostName = "example.com";
    mandatoryFeatures = [ "big-parallel" ];
  } ];
}
```

Which once declared:
- Doesn't allow you to change the config of a machine in other modules since `buildMachines` is of type `listOf`
- Even if that wasn't the case, `mandatoryFeatures` is a list still -> same problem
- In addition, due to `mandatoryFeatures` being a list, it means that one could specify the same settings multiple times, which wouldn't be a problem probably, but it's not nice

So, I'm thinking that this module could use some restructuring in the future to remove any `listOf`'s to allow overriding and such. With this expectation, I think it makes sense to currently only use this PR to make the existing module safer and more documented, such that it doesn't introduce anything other than what's there already. With this in mind, I think these `mandatoryExtraFeatures` and `supportedExtraFeatures` options can be removed, using `listOf str` for the non-Extra variant, falling in line with what it was previously.
