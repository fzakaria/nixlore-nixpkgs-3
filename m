From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] docbook: put DTDs in $out/share/xml instead of $out/xml
Date: Tue, 17 Oct 2017 12:46:55 +0000
Message-ID: <30428.rc145118326@nixpkgs.nixlore.dev>
In-Reply-To: <30428.patch.c8f65872b847@nixpkgs.nixlore.dev>
References: <30428@nixpkgs.nixlore.dev> <30428.patch.c8f65872b847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30428#discussion_r145118326
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh
> @@ -1,7 +1,8 @@
>  source $stdenv/setup
>  
> -mkdir -p $out/xml/dtd/docbook
> -cd $out/xml/dtd/docbook
> +dir=$out/share/${stdenv.lib.replaceStrings [ "-xml" ] [ "" ] name}/dtd

This would not work. You can use `${name/-xml/}` but people on IRC [recommend](https://botbot.me/freenode/nixos/2017-10-17/?msg=92400848&page=9) moving the builder to a Nix expression (`generic.nix`).
