From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Sat, 11 Apr 2020 18:02:09 +0000
Message-ID: <84139.rc407092652@nixpkgs.nixlore.dev>
In-Reply-To: <84139.rc407082138@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev> <84139.rc407082138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#discussion_r407092652
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -1,160 +1,423 @@
> [...]
> +            dockerImage = "alpine";
> +            dockerVolumes = [
> +              "/nix/store:/nix/store:ro"
> +              "/nix/var/nix/db:/nix/var/nix/db:ro"
> +              "/nix/var/nix/daemon-socket:/nix/var/nix/daemon-socket:ro"
> +            ];
> +            dockerDisableCache = true;
> +            preBuildScript = pkgs.writeScript "setup-container" '''

Added example for `shell` executor.
