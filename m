From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Sun, 21 Jul 2019 19:26:39 +0000
Message-ID: <64552.rc305632327@nixpkgs.nixlore.dev>
In-Reply-To: <64552.rc304132972@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev> <64552.rc304132972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#discussion_r305632327
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openrazer/daemon.nix b/pkgs/development/python-modules/openrazer/daemon.nix
> @@ -0,0 +1,76 @@
> [...]
> +  ];
> +
> +  preBuild = ''
> +    make openrazer-daemon
> +  '';
> +
> +  postBuild = ''
> +    DESTDIR="$out" PREFIX="" make manpages

Between the rejected [patch](https://github.com/openrazer/openrazer/pull/681) and `postBuild`, I was unable to get this working within the normal `buildPhase`.  Any other thoughts on what might work?
