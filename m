From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deno: init at 1.0.0
Date: Thu, 14 May 2020 01:57:53 +0000
Message-ID: <87653.rc424828171@nixpkgs.nixlore.dev>
In-Reply-To: <87653.patch.409a1f074e16@nixpkgs.nixlore.dev>
References: <87653@nixpkgs.nixlore.dev> <87653.patch.409a1f074e16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653#discussion_r424828171
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    installShellFiles # Install completions post-install
> +  ];
> +
> +  preBuild = ''
> +    # Check the rusty_v8 lib downloaded matches the Cargo.lock file
> +    rusty_v8_ver="$(grep 'name = "rusty_v8"' -A 1 Cargo.lock | grep "version =" | cut -d\" -f2)"
> +    if [ "$rusty_v8_ver" != "${rustyV8Ver}" ]; then
> +      printf "%s\n%s\n%s\n" 2>&1 \

Nit: you mean `1>&2` (or `>&2`).
