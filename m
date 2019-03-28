From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Carnix: 0.9 -> 0.10
Date: Thu, 28 Mar 2019 17:25:01 +0000
Message-ID: <58394.rc270115411@nixpkgs.nixlore.dev>
In-Reply-To: <58394.rc269383824@nixpkgs.nixlore.dev>
References: <58394@nixpkgs.nixlore.dev> <58394.rc269383824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58394#discussion_r270115411
X-GitHub-Login: P-E-Meunier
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

I believe it's pretty common for that particular dependency (aho-corasick).
