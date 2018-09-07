From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noti: init at 3.1.0
Date: Fri, 07 Sep 2018 02:22:54 +0000
Message-ID: <46111.rc215829547@nixpkgs.nixlore.dev>
In-Reply-To: <46111.rc215757879@nixpkgs.nixlore.dev>
References: <46111@nixpkgs.nixlore.dev> <46111.rc215757879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46111#discussion_r215829547
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/noti/default.nix b/pkgs/tools/misc/noti/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  goPackagePath = "github.com/variadico/noti";
> +
> +  goDeps = ./deps.nix;
> +
> +  preBuild = ''
> +    buildFlagsArray+=("-ldflags" "-X ${goPackagePath}/internal/command.Version=${version}")

It comes from `noti`'s Makefile and is only good for setting a release version in the final binary. I just tried building without it and it looks like the binary tells you where to find the latest version.
