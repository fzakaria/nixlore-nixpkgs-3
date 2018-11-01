From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Thu, 01 Nov 2018 15:33:26 +0000
Message-ID: <46844.rc230085602@nixpkgs.nixlore.dev>
In-Reply-To: <46844.rc229487521@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev> <46844.rc229487521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#discussion_r230085602
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gImageReader/default.nix b/pkgs/applications/misc/gImageReader/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake ninja
> +    intltool
> +    pkgconfig
> +  ]
> +  ++ [ wrapGAppsHook gobjectIntrospection ];

I tried to isolate gtk-specific packages so that if someone wants to add Qt support, it can make some packages optional. 
As a follow up of your comment, rather than having 2 lists, I merged the 2 and added a comment "gtk specific"
