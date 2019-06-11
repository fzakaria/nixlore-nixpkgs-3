From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 11 Jun 2019 16:56:34 +0000
Message-ID: <61312.rc292560589@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc291497599@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc291497599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r292560589
X-GitHub-Login: Yarny0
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

Done.
