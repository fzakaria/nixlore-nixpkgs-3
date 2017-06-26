From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Mon, 26 Jun 2017 17:30:05 +0000
Message-ID: <26716.rc124070448@nixpkgs.nixlore.dev>
In-Reply-To: <26716.patch.803797c6d698@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev> <26716.patch.803797c6d698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#discussion_r124070448
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -49,6 +49,10 @@ rec {
>      # access for example elixir built with different version of Erlang, use
>      # `beam.packages.erlangR19.elixir`.
>      elixir = packages.erlang.elixir;

You can replace these 4 lines with

    inherit (packages.erlang) elixir elixir-1_5 elixir-1_4 elixir-1_3;
