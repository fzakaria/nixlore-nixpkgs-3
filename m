From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent: secrecy improvements: non-store, non-Nix-source provisioning of secrets
Date: Fri, 24 Nov 2017 11:25:06 +0000
Message-ID: <31979.rc152949093@nixpkgs.nixlore.dev>
In-Reply-To: <31979.patch.c6f94c94011d@nixpkgs.nixlore.dev>
References: <31979@nixpkgs.nixlore.dev> <31979.patch.c6f94c94011d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31979#discussion_r152949093
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -65,27 +66,43 @@ in
> [...]
> +            ${copyOrEcho cfg.openssh.publicKey  "/var/lib/buildkite-agent/.ssh/id_rsa.pub" 600}
> 
> -            echo "${cfg.openssh.privateKey}" > /var/lib/buildkite-agent/.ssh/id_rsa
> -            ${pkgs.coreutils}/bin/chmod 600 /var/lib/buildkite-agent/.ssh/id_rsa
> -
> -            echo "${cfg.openssh.publicKey}" > /var/lib/buildkite-agent/.ssh/id_rsa.pub
> -            ${pkgs.coreutils}/bin/chmod 600 /var/lib/buildkite-agent/.ssh/id_rsa.pub
> +            cat > "/var/lib/buildkite-agent/buildkite-agent.cfg" <<EOF

Missing a comment why this is done this way, to prevent issues in the future
