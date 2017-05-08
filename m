From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glusterfs: update to 3.5.0
Date: Mon, 08 May 2017 18:17:34 +0000
Message-ID: <3070.rc115316489@nixpkgs.nixlore.dev>
In-Reply-To: <3070.patch.470f8cccc250@nixpkgs.nixlore.dev>
References: <3070@nixpkgs.nixlore.dev> <3070.patch.470f8cccc250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3070#discussion_r115316489
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
> @@ -1,25 +1,36 @@
> [...]
> +    '';
>    configureFlags = [
>      ''--with-mountutildir="$out/sbin"''
>      ];
> +  preInstall = ''
> +    substituteInPlace api/examples/Makefile --replace '$(DESTDIR)' $out
> +    substituteInPlace geo-replication/syncdaemon/Makefile --replace '$(DESTDIR)' $out
> +    substituteInPlace geo-replication/syncdaemon/Makefile --replace '$(DESTDIR)' $out

This duplicates the line above, is this on purpose?
