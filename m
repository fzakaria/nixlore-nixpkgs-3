From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glusterfs: update to 3.5.0
Date: Mon, 08 May 2017 18:15:03 +0000
Message-ID: <3070.rc115315940@nixpkgs.nixlore.dev>
In-Reply-To: <3070.patch.470f8cccc250@nixpkgs.nixlore.dev>
References: <3070@nixpkgs.nixlore.dev> <3070.patch.470f8cccc250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3070#discussion_r115315940
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
> @@ -1,25 +1,36 @@
> [...]
>      ''--with-mountutildir="$out/sbin"''
>      ];
> +  preInstall = ''
> +    substituteInPlace api/examples/Makefile --replace '$(DESTDIR)' $out
> +    substituteInPlace geo-replication/syncdaemon/Makefile --replace '$(DESTDIR)' $out
> +    substituteInPlace geo-replication/syncdaemon/Makefile --replace '$(DESTDIR)' $out
> +    substituteInPlace xlators/features/glupy/examples/Makefile --replace '$(DESTDIR)' $out
> +    substituteInPlace xlators/features/glupy/src/Makefile --replace '$(DESTDIR)' $out

Why are these `substituteInPlace`s necessary? Are they made obsolete by https://github.com/NixOS/nixpkgs/commit/d07154b3bc8876ef531a2922f7504e96e1510325#commitcomment-22059214 ?
