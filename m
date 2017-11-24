From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent: secrecy improvements: non-store, non-Nix-source provisioning of secrets
Date: Fri, 24 Nov 2017 17:08:59 +0000
Message-ID: <31979.rc153007674@nixpkgs.nixlore.dev>
In-Reply-To: <31979.patch.c6f94c94011d@nixpkgs.nixlore.dev>
References: <31979@nixpkgs.nixlore.dev> <31979.patch.c6f94c94011d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31979#discussion_r153007674
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -72,27 +72,20 @@ in
> [...]
> -            ${copyOrEcho cfg.openssh.privateKey "/var/lib/buildkite-agent/.ssh/id_rsa"     600}
> -            ${copyOrEcho cfg.openssh.publicKey  "/var/lib/buildkite-agent/.ssh/id_rsa.pub" 600}
> +            ${copy cfg.openssh.privateKeyPath "/var/lib/buildkite-agent/.ssh/id_rsa"     600}
> +            ${copy cfg.openssh.publicKeyPath  "/var/lib/buildkite-agent/.ssh/id_rsa.pub" 600}
> 
>              cat > "/var/lib/buildkite-agent/buildkite-agent.cfg" <<EOF
> -            token="${catOrLiteral cfg.token}"
> +            token="$(cat ${toString cfg.tokenPath})"

One big caveat here is that tokenPath needs to be on the machine running this build, so not something NixOS itself managed (but NixOps does).

I think we should clarify this in option descriptions.
