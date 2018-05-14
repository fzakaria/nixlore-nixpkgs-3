From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Mon, 14 May 2018 09:26:36 +0000
Message-ID: <40399.rc187887792@nixpkgs.nixlore.dev>
In-Reply-To: <40399.patch.51618113f481@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev> <40399.patch.51618113f481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#discussion_r187887792
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/dd-agent/dd-agent.nix b/nixos/modules/services/monitoring/dd-agent/dd-agent.nix
> @@ -188,50 +257,71 @@ in {
> [...]
> +        restartTriggers = [ cfg.package ddConf5 diskConfig networkConfig postgresqlConfig nginxConfig mongoConfig jmxConfig processConfig ];
> +      } attrs;
> +    in {
> +      dd-agent = makeService ({
> +        description = "Datadog agent monitor";
> +      } // (if newDog then {
> +          preStart = ''
> +            chown datadog /etc/dd-agent

This is not done recursively?
