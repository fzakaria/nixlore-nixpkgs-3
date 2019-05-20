From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: fixed missing python path
Date: Mon, 20 May 2019 23:14:51 +0000
Message-ID: <61653.rc285800160@nixpkgs.nixlore.dev>
In-Reply-To: <61653.patch.7af3d2198f73@nixpkgs.nixlore.dev>
References: <61653@nixpkgs.nixlore.dev> <61653.patch.7af3d2198f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61653#discussion_r285800160
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
> @@ -44,6 +44,12 @@ mkDerivation rec {
>      "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
>    ];
>  
> +  postInstall = ''
> +    for i in $out/bin/*; do
> +      wrapProgram $i --prefix PYTHONPATH : "$PYTHONPATH"

Can't we use `python3.pkgs.wrapPython`?
