From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: add basic tests
Date: Thu, 23 Jul 2020 22:37:56 +0000
Message-ID: <85976.rc459766481@nixpkgs.nixlore.dev>
In-Reply-To: <85976.patch.0be3b18d3e17@nixpkgs.nixlore.dev>
References: <85976@nixpkgs.nixlore.dev> <85976.patch.0be3b18d3e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85976#discussion_r459766481
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
> @@ -0,0 +1,175 @@
> [...]
> +    # graphics in GTK (e.g. cross for closing window in window title bar)
> +    # so it is pretty much required for applications using GTK.
> +    librsvg
> +
> +    # We use the wrapProgram function.
> +    makeWrapper
> +  ];
> +  substitutions = {

The `substitutions` make this a mass rebuild due to

https://github.com/NixOS/nixpkgs/blob/c61b6b1b18f9887243f9de4305c412837293738d/pkgs/build-support/trivial-builders.nix#L382-L384
