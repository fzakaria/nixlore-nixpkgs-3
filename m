From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/buildkite-agent: move to v3
Date: Fri, 17 Jan 2020 18:50:03 +0000
Message-ID: <77950.rc368083521@nixpkgs.nixlore.dev>
In-Reply-To: <77950.patch.63c310c07eb0@nixpkgs.nixlore.dev>
References: <77950@nixpkgs.nixlore.dev> <77950.patch.63c310c07eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77950#discussion_r368083521
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -74,13 +74,12 @@ in
> [...]
>        };
>  
> -      meta-data = mkOption {
> -        type = types.str;
> -        default = "";
> -        example = "queue=default,docker=true,ruby2=true";
> +      tags = mkOption {
> +        type = (types.attrsOf types.str);

```suggestion
        type = types.attrsOf types.str;
```
