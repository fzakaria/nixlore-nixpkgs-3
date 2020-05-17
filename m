From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: clean-ups & build docs
Date: Sun, 17 May 2020 20:10:21 +0000
Message-ID: <87904.rc426299771@nixpkgs.nixlore.dev>
In-Reply-To: <87904.rc426297697@nixpkgs.nixlore.dev>
References: <87904@nixpkgs.nixlore.dev> <87904.rc426297697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87904#discussion_r426299771
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
> @@ -1,61 +1,94 @@
> [...]
> +  buildInputs = [
> +    flex
> +    bison
> +    python3
> +    setupHook /*move .gir*/
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [
> +    cctools
> +  ];

Thanks for pointing this out.
