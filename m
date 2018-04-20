From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add stubby resolver daemon service module
Date: Fri, 20 Apr 2018 16:30:56 +0000
Message-ID: <38667.rc183104853@nixpkgs.nixlore.dev>
In-Reply-To: <38667.patch.16fbe8a0d24d@nixpkgs.nixlore.dev>
References: <38667@nixpkgs.nixlore.dev> <38667.patch.16fbe8a0d24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38667#discussion_r183104853
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,198 @@
> [...]
> +let
> +  cfg = config.services.stubby;
> +
> +  stateDir = "/var/lib/stubby";
> +  fallbacks = concatMapStringsSep "\n  " (x: "- ${x}") cfg.fallbackProtocols;
> +  listeners = concatMapStringsSep "\n  " (x: "- ${x}") cfg.listenAddresses;
> +  # By default, the recursive resolvers maintained by the getdns
> +  # project itself are enabled. More information about both getdns's servers, # as well as third party options for upstream resolvers, can be found here:

Missed a line break here
