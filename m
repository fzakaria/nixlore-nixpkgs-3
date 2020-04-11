From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Sat, 11 Apr 2020 16:33:15 +0000
Message-ID: <84139.rc407083302@nixpkgs.nixlore.dev>
In-Reply-To: <84139.rc407082428@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev> <84139.rc407082428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#discussion_r407083302
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -1,160 +1,423 @@
> [...]
> +
> +              <literal>CI_SERVER_URL=&lt;CI server URL&gt;</literal>
> +
> +              <literal>REGISTRATION_TOKEN=&lt;registration secret&gt;</literal>
> +            '';
> +            type = types.path;
> +          };
> +          environmentVariables = mkOption {

Yeah, i can make this an `attrset`.
Secrets could be passed using `registrationConfigFile`.
