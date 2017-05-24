From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua packages: propagate libs with a setupHook
Date: Wed, 24 May 2017 16:30:20 +0000
Message-ID: <25846.rc118301229@nixpkgs.nixlore.dev>
In-Reply-To: <25846.patch.7e4a06c17db1@nixpkgs.nixlore.dev>
References: <25846@nixpkgs.nixlore.dev> <25846.patch.7e4a06c17db1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25846#discussion_r118301229
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generic/default.nix b/pkgs/development/lua-modules/generic/default.nix
> @@ -1,24 +1,37 @@
> [...]
> -    //
> -    {
> -      name = "lua${lua.luaversion}-" + attrs.name;
> -      buildInputs = buildInputs ++ [ lua ];
> -    }
> -  )
> +    # The function addToSearchPathWithCustomDelimiter breaks with ";" in
> +    # the search path.

why would you use a semi colon instead of a colon?
