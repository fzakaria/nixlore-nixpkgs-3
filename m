From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guile_3_0, chicken, erlang, neovim-unwrapped and 3 more: fix shebangs and enable strictDeps
Date: Sun, 13 Dec 2026 23:40:08 +0000
Message-ID: <602004.rc4906896183@nixpkgs.nixlore.dev>
In-Reply-To: <602004.patch.cdd5ee322b51@nixpkgs.nixlore.dev>
References: <602004@nixpkgs.nixlore.dev> <602004.patch.cdd5ee322b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602004#discussion_r4906896183
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -95,15 +95,22 @@ stdenv.mkDerivation {
> [...]
>      libxslt
>      libxml2
> -  ];
> +  ]
> +  # Wraps the programs with the GSettings and GTK paths of the wx GUI
> +  ++ optionals (wxSupport && !stdenv.hostPlatform.isDarwin) [ wrapGAppsHook3 ]
> +  # javac builds jinterface
> +  ++ optionals javacSupport [ openjdk11 ];

It is already specified in `buildInputs` on line 120, so no need to list it twice
