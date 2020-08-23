From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sun, 23 Aug 2020 16:43:53 +0000
Message-ID: <49413.rc475240001@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc475196330@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc475196330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475240001
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    workaround-opencollective-buildfailures
> +    makeWrapper
> +    nodePackages.node-pre-gyp
> +  ];
> +
> +  preRebuild = ''
> +    # Fix for not being able to connect to mysql using domain sockets.
> +    patch -p1 ./use-mysql-over-domain-socket.patch

I believe it worked because rejected patches would result in a build failure, but I added the braces to be extra sure.
