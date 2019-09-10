From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Multiple buildkite agent support
Date: Tue, 10 Sep 2019 01:43:51 +0000
Message-ID: <68378.rc322521343@nixpkgs.nixlore.dev>
In-Reply-To: <68378.patch.8d69a9d425f6@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev> <68378.patch.8d69a9d425f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378#discussion_r322521343
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
> @@ -43,10 +44,20 @@ in
> [...]
> -        default = "/var/lib/buildkite-agent";
> -        description = "The workdir for the agent";
> -        type = types.str;
> +      userName = mkOption {
> +        readOnly = true;
> +        default = name;
> +        description = ''
> +          Username of the systemd service this will run as.

Maybe use `default = "buildkite-${name}"` instead? I think it would be weird for it to e.g. allocate a user named `foo` just because one uses `foo` as the attribute name.
