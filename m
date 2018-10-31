From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Wed, 31 Oct 2018 05:51:41 +0000
Message-ID: <49499.rc229570863@nixpkgs.nixlore.dev>
In-Reply-To: <49499.patch.1a8d6646d59a@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev> <49499.patch.1a8d6646d59a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#discussion_r229570863
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-terminal/default.nix b/pkgs/desktops/deepin/deepin-terminal/default.nix
> @@ -1,55 +1,61 @@
> [...]
> -      name = "remove-vendor.patch";
> -      url = https://git.archlinux.org/svntogit/community.git/plain/trunk/remove-vendor.patch?h=packages/deepin-terminal&id=de701614c19c273b98b60fd6790795ff7d8a157e;
> -      sha256 = "0g7hhvr7ay9g0cgc6qqvzhbcwvbzvrrilbn8w46ypfzj7w5hlkqv";
> -    })
> -  ];
> -
> -  postPatch = ''
> -    substituteInPlace ssh_login.sh --replace /usr/lib/deepin-terminal/zssh "${zssh}/bin/zssh"

Is zssh no longer used? We can remove it from nixpkgs since it was only added for deepin-terminal.
