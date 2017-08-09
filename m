From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: add lame support
Date: Wed, 09 Aug 2017 10:34:10 +0000
Message-ID: <28068.rc132147355@nixpkgs.nixlore.dev>
In-Reply-To: <28068.patch.f337be57eefd@nixpkgs.nixlore.dev>
References: <28068@nixpkgs.nixlore.dev> <28068.patch.f337be57eefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28068#discussion_r132147355
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -105,6 +107,7 @@ in stdenv.mkDerivation rec {
>        (mkFlag mmsSupport "mms")
>        (mkFlag mpg123Support "mpg123")
>        (mkFlag aacSupport "aac")
> +      (mkFlag lameSupport "lame-encoder")

This is in regard to all flags passed to ./configure: A lot of them are on "auto" mode, turning themselves on when the respective library is found. I don't know the rationale of passing these flags explicitly, so I'd remove those.
