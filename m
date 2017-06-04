From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipmiview: 2.11.0 -> 2.12.0
Date: Sun, 04 Jun 2017 07:38:09 +0000
Message-ID: <26337.rc120002869@nixpkgs.nixlore.dev>
In-Reply-To: <26337.patch.c2d1cf5f3645@nixpkgs.nixlore.dev>
References: <26337@nixpkgs.nixlore.dev> <26337.patch.c2d1cf5f3645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26337#discussion_r120002869
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ipmiview/default.nix b/pkgs/applications/misc/ipmiview/default.nix
> @@ -24,8 +24,9 @@ stdenv.mkDerivation rec {
>     installPhase = ''
>       mkdir -p $out/bin
>       cp -R . $out/
> -     echo "$out/jre/bin/java -jar $out/IPMIView20.jar" > $out/bin/IPMIView
> -     chmod +x $out/bin/IPMIView
> +     makeWrapper $out/jre/bin/java $out/bin/IPMIView \
> +       --prefix PATH : "$out/jre/bin" \

Try again, with this in place.
