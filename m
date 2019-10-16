From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vit 2.0.0
Date: Wed, 16 Oct 2019 18:44:57 +0000
Message-ID: <71197.rc335648158@nixpkgs.nixlore.dev>
In-Reply-To: <71197.patch.eb591521369a@nixpkgs.nixlore.dev>
References: <71197@nixpkgs.nixlore.dev> <71197.patch.eb591521369a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71197#discussion_r335648158
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/vit/default.nix b/pkgs/applications/misc/vit/default.nix
> @@ -1,40 +1,37 @@
> [...]
> +    tzlocal
> +    urwid
> +  ];
>  
> -  postInstall = ''
> -    wrapProgram $out/bin/vit --prefix PERL5LIB : $PERL5LIB
> -  '';
> +  makeWrapperArgs = [ "--prefix" "PATH" ":" "${taskwarrior}/bin" ];

please --suffix so it can be overriden in PATH
