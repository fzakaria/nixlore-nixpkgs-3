From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildkite: allow configuration and actual use of agent-specific hooks
Date: Fri, 08 Dec 2017 21:39:28 +0000
Message-ID: <32387.rc155881606@nixpkgs.nixlore.dev>
In-Reply-To: <32387.rc155831169@nixpkgs.nixlore.dev>
References: <32387@nixpkgs.nixlore.dev> <32387.rc155831169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32387#discussion_r155881606
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -98,10 +106,12 @@ in
> [...]
>              meta-data="${cfg.meta-data}"
> -            hooks-path="${pkgs.buildkite-agent}/share/hooks"
> +            hooks-path="${cfg.hooks-path}"
>              build-path="/var/lib/buildkite-agent/builds"
>              bootstrap-script="${pkgs.buildkite-agent}/share/bootstrap.sh"
>              EOF
> +
> +            chmod +x ${cfg.hooks-path}/* 2>/dev/null || true # Guard against read-only paths.

The default does indeed point to a read-only store path -- but a different value might be used -- one pointing to a non-read-only location.

I've set the default to match the old value, although I agree that the old value doesn't make a lot of sense.

Do you have a better idea for the default?
