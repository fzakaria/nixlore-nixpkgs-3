From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Thu, 02 Apr 2020 22:09:22 +0000
Message-ID: <84139.rc402624644@nixpkgs.nixlore.dev>
In-Reply-To: <84139.rc402623550@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev> <84139.rc402623550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#discussion_r402624644
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner-multi.nix b/nixos/modules/services/continuous-integration/gitlab-runner-multi.nix
> @@ -0,0 +1,231 @@
> [...]
> +              Limit number of concurrent requests for new jobs from GitLab.
> +            '';
> +          };
> +        };
> +      });
> +    };
> +  };
> +  config = mkIf (cfg.enable && cfg.services != { }) {

There is no point in running `gitlab-runner` without any runner services. It also will complain that  there is no `/var/lib/gitlab-runner/.gitlab-runner/config.toml`.
