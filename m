From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peercoin: init 0.6.2
Date: Sat, 10 Jun 2017 22:40:43 +0000
Message-ID: <26508.rc121267767@nixpkgs.nixlore.dev>
In-Reply-To: <26508.patch.0d857af28673@nixpkgs.nixlore.dev>
References: <26508@nixpkgs.nixlore.dev> <26508.patch.0d857af28673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26508#discussion_r121267767
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/peercoin.nix b/pkgs/applications/altcoins/peercoin.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  configureFlags = [ "--with-boost-libdir=${boost.out}/lib" ]
> +                     ++ optionals withGui [ "--with-gui=qt4" ];
> +
> +  buildPhase = ''
> +    qmake
> +    make
> +    find

should be probably removed
