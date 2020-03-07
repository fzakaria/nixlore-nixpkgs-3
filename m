From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goattracker: init at 2.75
Date: Sat, 07 Mar 2020 22:14:38 +0000
Message-ID: <81025.rc389316084@nixpkgs.nixlore.dev>
In-Reply-To: <81025.rc388273782@nixpkgs.nixlore.dev>
References: <81025@nixpkgs.nixlore.dev> <81025.rc388273782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81025#discussion_r389316084
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/goattracker/default.nix b/pkgs/applications/audio/goattracker/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    ${desktopItem.buildCommand}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A crossplatform music editor for creating Commodore 64 music. Uses reSID library by Dag Lem and supports alternatively HardSID & CatWeasel devices";
> +    homepage = "https://cadaver.github.io/tools.html";
> +    downloadPage = "https://sourceforge.net/projects/goattracker2/";
> +    license = licenses.gpl2Plus;

Oh. Oh no. The licensing is awful, there are at least 3 different ones and the expr.h one is definitely not free...

Still, debian, ubuntu, a bunch of bsds, and others, are all packaging it as gpl2+ since a long time, so I myself am going to trust them and assume this is some sort of weird dual licensing.
