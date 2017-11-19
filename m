From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: make home directory configurable
Date: Sun, 19 Nov 2017 09:13:15 +0000
Message-ID: <31812.rc151858903@nixpkgs.nixlore.dev>
In-Reply-To: <31812.rc151853755@nixpkgs.nixlore.dev>
References: <31812@nixpkgs.nixlore.dev> <31812.rc151853755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31812#discussion_r151858903
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -44,7 +44,7 @@ database: {
>  }
>  event_cache_size: "${cfg.event_cache_size}"
>  verbose: ${cfg.verbose}
> -log_file: "/var/log/matrix-synapse/homeserver.log"
> +log_file: "${cfg.dataDir}/homeserver.log"

I think two separate commits for to unrealted changes should do, however I don't think that it's necessary to even open another PR :)
