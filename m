From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Sat, 09 Feb 2019 21:35:53 +0000
Message-ID: <54425.rc255314514@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r201424521@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r201424521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r255314514
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/generate-config.nix b/nixos/modules/services/misc/sourcehut/generate-config.nix
> @@ -0,0 +1,168 @@
> [...]
> +  hasLists = elem "lists" cfg.services;
> +  hasMan = elem "man" cfg.services;
> +  hasTodo = elem "todo" cfg.services;
> +
> +  inherit (import ./helpers.nix { inherit lib; }) generateConnectionString;
> +
> +  generateBaseServiceConfig = serviceConfig: ''
> +    origin=http://${serviceConfig.domain}

This seems fixed in e462c78c4c38 with server.protocol.
