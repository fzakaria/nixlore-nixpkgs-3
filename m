From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Carnix: 0.9 -> 0.10
Date: Wed, 27 Mar 2019 02:16:35 +0000
Message-ID: <58394.rc269383824@nixpkgs.nixlore.dev>
In-Reply-To: <58394.patch.81d9ddab1ae1@nixpkgs.nixlore.dev>
References: <58394@nixpkgs.nixlore.dev> <58394.patch.81d9ddab1ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58394#discussion_r269383824
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/crates-io.nix b/pkgs/build-support/rust/crates-io.nix
> @@ -4,6 +4,30 @@ let inherit (lib.lists) fold;
> [...]
> +    memchr."${deps.aho_corasick."0.6.10".memchr}".default = true;
> +  }) [
> +    (features_.memchr."${deps."aho_corasick"."0.6.10"."memchr"}" deps)
> +  ];
> +
> +
> +# end
>  # aho-corasick-0.6.8

Does this need multiple versions of the same packages?
