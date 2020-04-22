From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix networkd not restarting on unit changes
Date: Wed, 22 Apr 2020 22:24:24 +0000
Message-ID: <85815.rc413373920@nixpkgs.nixlore.dev>
In-Reply-To: <85815.patch.f332109ebf67@nixpkgs.nixlore.dev>
References: <85815@nixpkgs.nixlore.dev> <85815.patch.f332109ebf67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85815#discussion_r413373920
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
> @@ -225,7 +225,7 @@ in {
>            Restart = "always";
>            RestartSec = 2;
>          };
> -        restartTriggers = [ datadogPkg ] ++ attrNames etcfiles;
> +        restartTriggers = [ datadogPkg ] ++  map (x: x.source) (attrValues etcfiles);

same for here, we'd also need a better commit message.
