From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: add x11Support for darwin
Date: Sun, 19 Aug 2018 01:56:52 +0000
Message-ID: <44630.rc211089672@nixpkgs.nixlore.dev>
In-Reply-To: <44630.rc208326629@nixpkgs.nixlore.dev>
References: <44630@nixpkgs.nixlore.dev> <44630.rc208326629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44630#discussion_r211089672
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

This should probably be propagated here. Looks like it's causing newly failing:

https://hydra.nixos.org/eval/1474251#tabs-now-fail
