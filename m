From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Run riak with its `dataDir` as `HOME` so Erlang cookie can be written
Date: Thu, 22 Sep 2016 22:52:25 +0000
Message-ID: <18853.rc80153580@nixpkgs.nixlore.dev>
In-Reply-To: <18853.patch.6d3b06ce37d1@nixpkgs.nixlore.dev>
References: <18853@nixpkgs.nixlore.dev> <18853.patch.6d3b06ce37d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18853#discussion_r80153580
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/riak.nix b/nixos/modules/services/databases/riak.nix
> @@ -108,6 +108,7 @@ in
>          pkgs.bash
>        ];
>  
> +      environment.HOME = "${cfg.dataDir}";

perhaps add a comment explaining the issue with the erlang cookie, for future reference
