From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Thu, 02 Apr 2020 22:22:27 +0000
Message-ID: <84139.rc402630153@nixpkgs.nixlore.dev>
In-Reply-To: <84139.rc402628769@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev> <84139.rc402628769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#discussion_r402630153
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner-multi.nix b/nixos/modules/services/continuous-integration/gitlab-runner-multi.nix
> @@ -0,0 +1,231 @@
> [...]
> +              Configuration file used got gitlab-runner registration.
> +              It is a list of environment variables.
> +              A list of all supported environment variables can be found
> +              in
> +                 gitlab-runner register --help
> +              One that you probably want to set is
> +              CI_SERVER_URL=<CI server URL>
> +              REGISTRATION_TOKEN=<registration secret>

> How can I use this module without adding secrets to the nix-store?

Just set `registrationConfigFile` to some path that isn't in nix store.
