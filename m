From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xvfb-run: clean up and update package
Date: Thu, 28 Nov 2019 17:11:01 +0000
Message-ID: <74499.rc351883908@nixpkgs.nixlore.dev>
In-Reply-To: <74499.rc351868408@nixpkgs.nixlore.dev>
References: <74499@nixpkgs.nixlore.dev> <74499.rc351868408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74499#discussion_r351883908
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
> @@ -1,29 +1,38 @@
> [...]
> -      --prefix PATH : ${stdenv.lib.makeBinPath [ getopt xorgserver xauth which utillinux gawk coreutils ]}
> +      --prefix PATH : ${stdenv.lib.makeBinPath [ getopt xorgserver xauth utillinux gawk coreutils ]}
>    '';
>  
>    meta = with stdenv.lib; {
> +    description = "A wrapper for the Xvfb command which simplifies the task of running commands";
> +    homepage = src.meta.homepage +  "debian/local";
> +    license = licenses.mit;

Since the script itself has no license information, the general license for the repo applies.

https://salsa.debian.org/xorg-team/xserver/xorg-server/blob/debian-unstable/COPYING

But the manpage is GPL ;)

Which seems messed up and unintended... maybe open an issue upstream to clearify.
