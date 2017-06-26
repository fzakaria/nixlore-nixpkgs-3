From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Mon, 26 Jun 2017 17:41:29 +0000
Message-ID: <26716.rc124073056@nixpkgs.nixlore.dev>
In-Reply-To: <26716.patch.803797c6d698@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev> <26716.patch.803797c6d698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#discussion_r124073056
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -49,6 +49,10 @@ rec {
>      # access for example elixir built with different version of Erlang, use
>      # `beam.packages.erlangR19.elixir`.
>      elixir = packages.erlang.elixir;
> +    elixir-1_5 = packages.erlang.elixir-1_5;

the naming convention for attributes is `elixir_1_5` or `elixir15` and since this is an rc release it should be suffixed to make that explicit.
