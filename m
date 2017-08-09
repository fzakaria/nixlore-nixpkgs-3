From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: add lame support
Date: Wed, 09 Aug 2017 10:35:35 +0000
Message-ID: <28068.rc132147651@nixpkgs.nixlore.dev>
In-Reply-To: <28068.patch.f337be57eefd@nixpkgs.nixlore.dev>
References: <28068@nixpkgs.nixlore.dev> <28068.patch.f337be57eefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28068#discussion_r132147651
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -72,6 +73,7 @@ in stdenv.mkDerivation rec {
>      ++ opt mmsSupport libmms
>      ++ opt mpg123Support mpg123
>      ++ opt aacSupport faad2
> +    ++ opt lameSupport lame

To keep in line with the other lines, I decided to use `lame` instead of `lame.lib`. All of them not using the `.lib` variant, building mpd requires downloading docs and bins for all of these.
