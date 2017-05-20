From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] madonctl: init at 0.1.0
Date: Sat, 20 May 2017 17:24:19 +0000
Message-ID: <25086.rc117613803@nixpkgs.nixlore.dev>
In-Reply-To: <25086.patch.ce301fd4ab47@nixpkgs.nixlore.dev>
References: <25086@nixpkgs.nixlore.dev> <25086.patch.ce301fd4ab47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25086#discussion_r117613803
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/madonctl/default.nix b/pkgs/applications/misc/madonctl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  # How to update:
> +  # go get -u github.com/McKael/madonctl
> +  # cd $GOPATH/src/github.com/McKael/madonctl
> +  # git checkout v<version-number>
> +  # go2nix save
> +
> +  goDeps = ./deps.nix;

This file is usually checked in as well? As it is, it doesn't seem like `nix-build -A madonctl` could work without further intervention.
