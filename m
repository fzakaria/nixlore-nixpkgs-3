From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Wed, 27 Feb 2019 07:39:49 +0000
Message-ID: <56446.rc260623071@nixpkgs.nixlore.dev>
In-Reply-To: <56446.patch.3731835efce7@nixpkgs.nixlore.dev>
References: <56446@nixpkgs.nixlore.dev> <56446.patch.3731835efce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56446#discussion_r260623071
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fish.nix b/nixos/tests/fish.nix
> @@ -0,0 +1,18 @@
> [...]
> +  name = "fish";
> +
> +  machine =
> +    { pkgs, ... }:
> +
> +    {
> +      programs.fish.enable = true;
> +      environment.systemPackages = [ pkgs.procps pkgs.coreutils ];

```suggestion
      environment.systemPackages = with pkgs; [
        coreutils
        procps # kill collides with coreutils to test https://github.com/NixOS/nixpkgs/issues/56432
      ];
```
