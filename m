From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Fri, 01 May 2020 09:30:46 +0000
Message-ID: <84139.rc418477380@nixpkgs.nixlore.dev>
In-Reply-To: <84139.patch.3853c2711126@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev> <84139.patch.3853c2711126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#discussion_r418477380
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -1,160 +1,493 @@
> [...]
> +      description = "GitLab Runner services.";
> +      default = { };
> +      example = literalExample ''
> +        {
> +          # runner for building in docker via host's nix-daemon
> +          # nix store will be readable in runner, might be insecure
> +          nix = {
> +            registrationConfigFile = pkgs.writeText "gitlab-runner-nix-registration" '''

Maybe we shouldn't in the example advertise a method that exposes your registration token to the nix store.

Could we instead fo something like
```suggestion
            registrationConfigFile = "/run/secrets/gitlab-runner-registration"
```

And explain what variables need to be in the file?
