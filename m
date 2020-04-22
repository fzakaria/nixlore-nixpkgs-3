From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playonlinux: fix build
Date: Wed, 22 Apr 2020 11:01:20 +0000
Message-ID: <85661.rc412883848@nixpkgs.nixlore.dev>
In-Reply-To: <85661.patch.c250c99c5068@nixpkgs.nixlore.dev>
References: <85661@nixpkgs.nixlore.dev> <85661.patch.c250c99c5068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85661#discussion_r412883848
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/playonlinux/default.nix b/pkgs/applications/misc/playonlinux/default.nix
> @@ -27,25 +27,25 @@
> [...]
> -      wine
> -      xdg-user-dirs
> -      xterm
> -      which
> -      curl
> -      jq
> -    ];
> +  binpath = stdenv.lib.makeBinPath [

beware the trailing space
