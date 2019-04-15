From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawpile: add build options and split into multiple top-level attrs
Date: Mon, 15 Apr 2019 22:23:20 +0000
Message-ID: <57573.rc275567064@nixpkgs.nixlore.dev>
In-Reply-To: <57573.rc274997734@nixpkgs.nixlore.dev>
References: <57573@nixpkgs.nixlore.dev> <57573.rc274997734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57573#discussion_r275567064
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawpile/default.nix b/pkgs/applications/graphics/drawpile/default.nix
> @@ -1,48 +1,89 @@
> [...]
>    ];
> -  configurePhase = "cmake -DCMAKE_INSTALL_PREFIX=$out .";
> +  buildInputs =
> +    commonDeps ++
> +    optionals buildClient      clientDeps ++
> +    optionals buildServer      serverDeps ++
> +    optionals enableKisTablet  kisDeps    ;
> +  configurePhase = ''

Thanks for the fixup!
