From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: clean-ups & build docs
Date: Sun, 17 May 2020 19:48:27 +0000
Message-ID: <87904.rc426297697@nixpkgs.nixlore.dev>
In-Reply-To: <87904.patch.c9857dee7db3@nixpkgs.nixlore.dev>
References: <87904@nixpkgs.nixlore.dev> <87904.patch.c9857dee7db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87904#discussion_r426297697
X-GitHub-Login: Mic92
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

I would say that all of these tools should be in `nativeBuildInputs`.
