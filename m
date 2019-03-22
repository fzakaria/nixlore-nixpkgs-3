From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/elastic-apm-server: init
Date: Fri, 22 Mar 2019 18:21:43 +0000
Message-ID: <57995.rc268288450@nixpkgs.nixlore.dev>
In-Reply-To: <57995.patch.e52de4e0a929@nixpkgs.nixlore.dev>
References: <57995@nixpkgs.nixlore.dev> <57995.patch.e52de4e0a929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57995#discussion_r268288450
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/beats/apm-server.nix b/nixos/modules/services/logging/beats/apm-server.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +with lib;
> +
> +let
> +
> +  beatslib = import ./lib.nix { inherit lib pkgs; };
> +
> +  mkApmServerConfig = cfg: {

No need to define functions when you only use them for one argument, just define the result directly.
