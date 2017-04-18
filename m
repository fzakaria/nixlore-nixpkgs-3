From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slock: add configFile support
Date: Tue, 18 Apr 2017 19:06:27 +0000
Message-ID: <24994.rc112038123@nixpkgs.nixlore.dev>
In-Reply-To: <24994.patch.224f4da5f9d3@nixpkgs.nixlore.dev>
References: <24994@nixpkgs.nixlore.dev> <24994.patch.224f4da5f9d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24994#discussion_r112038123
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/slock/default.nix b/pkgs/misc/screensavers/slock/default.nix
> @@ -1,12 +1,14 @@
> [...]
>    name = "slock-1.4";
>    src = fetchurl {
>      url = "http://dl.suckless.org/tools/${name}.tar.gz";
>      sha256 = "0sif752303dg33f14k6pgwq2jp1hjyhqv6x4sy3sj281qvdljf5m";
>    };
>    buildInputs = [ xproto libX11 libXext libXrandr ];
>    installFlags = "DESTDIR=\${out} PREFIX=";
> +  configFile = optionalString (conf!=null) (writeText "config.def.h" conf);

writeText is not defined in this file
