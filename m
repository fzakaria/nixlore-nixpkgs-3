From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generalize building of LFE
Date: Tue, 11 Jul 2017 08:03:36 +0000
Message-ID: <27295.rc126620791@nixpkgs.nixlore.dev>
In-Reply-To: <27295.patch.c87d4d4a19ed@nixpkgs.nixlore.dev>
References: <27295@nixpkgs.nixlore.dev> <27295.patch.c87d4d4a19ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27295#discussion_r126620791
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -58,7 +58,7 @@ rec {
>      # `beam.packages.erlangR19.elixir`.
>      inherit (packages.erlang) elixir elixir_1_5_rc elixir_1_4 elixir_1_3;
>  
> -    lfe = packages.erlang.lfe;
> +    inherit (packages.erlang) lfe lfe_1_2;

You need to re-inherit it in `pkgs/top-level/all-packages.nix` if you want it to be available at top level (I think it should be there)
