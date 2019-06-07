From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Fri, 07 Jun 2019 08:29:56 +0000
Message-ID: <61312.rc291497599@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.fe0bfb3fec22@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.fe0bfb3fec22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r291497599
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  ];
> +  sourceRoot = ".";
> +
> +  postUnpack = ''
> +    for debfile in *.deb
> +    do
> +      ar -xv "$debfile"
> +      tar --verbose --xz --extract --file=data.tar.xz

Please remove all `--verbose` flags. They clutter the logs without providing useful information.
