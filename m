From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Fri, 01 May 2020 09:23:10 +0000
Message-ID: <84139.rc418475326@nixpkgs.nixlore.dev>
In-Reply-To: <84139.patch.3853c2711126@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev> <84139.patch.3853c2711126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#discussion_r418475326
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -1,160 +1,493 @@
> [...]
> 
> -        <option>configFile</option> takes precedence over <option>configOptions</option>.
> +        <option>configFile</option> takes precedence over <option>services</option>.
> +        <option>checkInterval</option> and <option>concurrent</option> will be ignored too.
> 
> -        Warning: Not using <option>configFile</option> will potentially result in secrets
> -        leaking into the WORLD-READABLE nix store.
> +        Warning: Do NOT use this option unless forced,

what do you mean with "forced" here? under gunpoint? :P 

do we want to add a deprecation warning to this option?
