From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: add x11Support for darwin
Date: Tue, 07 Aug 2018 17:54:37 +0000
Message-ID: <44630.rc208326629@nixpkgs.nixlore.dev>
In-Reply-To: <44630.patch.2286655abd99@nixpkgs.nixlore.dev>
References: <44630@nixpkgs.nixlore.dev> <44630.patch.2286655abd99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44630#discussion_r208326629
X-GitHub-Login: matthewbauer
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

Do you need this with x11? We might want something like ```withQuartz``` or similar to provide here.
