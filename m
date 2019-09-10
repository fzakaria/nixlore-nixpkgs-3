From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Multiple buildkite agent support
Date: Tue, 10 Sep 2019 01:46:48 +0000
Message-ID: <68378.rc322521825@nixpkgs.nixlore.dev>
In-Reply-To: <68378.patch.8d69a9d425f6@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev> <68378.patch.8d69a9d425f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378#discussion_r322521825
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
> @@ -93,26 +108,26 @@ in
> [...]
> -            '';
> -          };
> -        };
> +      sshKeyPath = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = ''
> +          Private agent SSH key.

The best way to prevent this from going into the store is to use `toString` in an `apply` directly like
```nix
mkOption {
  apply = final: if final == null then null else toString final;
}
```

Then you don't need to worry about using the result of this option without `toString` (and the `toString` below can be removed).
