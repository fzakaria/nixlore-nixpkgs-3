From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amarok: add last.fm support, bump version
Date: Sun, 17 May 2020 19:03:45 +0000
Message-ID: <88016.rc426293572@nixpkgs.nixlore.dev>
In-Reply-To: <88016.rc426272639@nixpkgs.nixlore.dev>
References: <88016@nixpkgs.nixlore.dev> <88016.rc426272639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88016#discussion_r426293572
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/amarok/default.nix b/pkgs/applications/audio/amarok/default.nix
> @@ -3,21 +3,21 @@
> [...]
> -, curl, ffmpeg, gdk-pixbuf, libaio, libmtp, loudmouth, lzo, lz4, mysql57, pcre, snappy, taglib, taglib_extras
> +, curl, ffmpeg, gdk-pixbuf, libaio, liblastfm, libmtp, loudmouth, lzo, lz4, mysql57, pcre, snappy, taglib, taglib_extras
>  }:
>  
>  mkDerivation rec {
>    pname = "amarok";
> -  version = "2.9.0-20190824";
> +  version = "2.9.0-20200517";

The documentation sadly says nothing about `pname` or `version`, it just says the resulting `name` should be in format `foo-unstable-YYYY-MM-DD`. Unfortunately, there are more ways how to achieve that.

See my comment here about options being discussed: https://github.com/NixOS/nixpkgs/pull/88023#issuecomment-629844186

I am fine with both options.
