From: "s9gf4ult" <s9gf4ult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Tue, 20 Nov 2018 19:16:25 +0000
Message-ID: <50851.rc235135217@nixpkgs.nixlore.dev>
In-Reply-To: <50851.rc235126916@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev> <50851.rc235126916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#discussion_r235135217
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ qmake ccache  ] ;
> +  buildInputs = [ qtbase qtwebkit ] ;
> +
> +  doCheck = true;
> +
> +  patches = [ ./build.patch ] ;

Patch is little bit more complex, than just replacement of `/usr` то `$out` AFAIR
