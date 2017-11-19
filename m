From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: make home directory configurable
Date: Sun, 19 Nov 2017 06:11:50 +0000
Message-ID: <31812.rc151855641@nixpkgs.nixlore.dev>
In-Reply-To: <31812.rc151853755@nixpkgs.nixlore.dev>
References: <31812@nixpkgs.nixlore.dev> <31812.rc151853755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31812#discussion_r151855641
X-GitHub-Login: eqyiel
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

@fpletz I don't have strong feelings either way - should I amend this PR or make another one to remove it?
