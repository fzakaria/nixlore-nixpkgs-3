From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Sun, 09 Jul 2017 07:54:49 +0000
Message-ID: <25274.rc126298385@nixpkgs.nixlore.dev>
In-Reply-To: <25274.rc126290010@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev> <25274.rc126290010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#discussion_r126298385
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -1,81 +1,129 @@
> [...]
> +          libgcrypt makeWrapper cmake asciidoctor
> +          ]
> +        ++ optionals stdenv.isDarwin [ libobjc libresolv ]
> +        ++ concatMap (p: p.buildInputs) enabledPlugins
> +        ++ extraBuildInputs;
> +
> +      NIX_CFLAGS_COMPILE = "-I${python}/include/${python.libPrefix}"
> +        # Fix '_res_9_init: undefined symbol' error

This is the same as before. I don't see a reason to change it.
