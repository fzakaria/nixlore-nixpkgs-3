From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sun, 23 Aug 2020 09:32:06 +0000
Message-ID: <49413.rc475196330@nixpkgs.nixlore.dev>
In-Reply-To: <49413.patch.36c16fa7e310@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.patch.36c16fa7e310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475196330
X-GitHub-Login: timokau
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

Does this work? It would surprise me, since the patch file shouldn't be in the working directory during the build. I believe it should be `{./use-mysql-over-domain-socket.patch}` to make sure `nix` copies the file into the store. `nix` will then replace this by a path to the patch in the store.
