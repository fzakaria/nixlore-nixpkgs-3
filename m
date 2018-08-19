From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: add x11Support for darwin
Date: Sun, 19 Aug 2018 11:11:00 +0000
Message-ID: <44630.rc211099651@nixpkgs.nixlore.dev>
In-Reply-To: <44630.rc208326629@nixpkgs.nixlore.dev>
References: <44630@nixpkgs.nixlore.dev> <44630.rc208326629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44630#discussion_r211099651
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk+/3.x.nix b/pkgs/development/libraries/gtk+/3.x.nix
> @@ -36,12 +37,12 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> -  buildInputs = [ libxkbcommon epoxy json-glib ];
> +  buildInputs = [ libxkbcommon epoxy json-glib ]
> +    ++ optionals stdenv.isDarwin [ AppKit Cocoa ];

My bad, I forgot that didn't test the dependent packages yet. Because frameworks are impure they shouldn't be propagated unless there's a good reason to do so. Which is only `Cocoa` in this case. https://github.com/NixOS/nixpkgs/compare/90b991625b45...ac95ddb008a0
