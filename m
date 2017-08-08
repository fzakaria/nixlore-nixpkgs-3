From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.feedgen: init at 0.5.1
Date: Tue, 08 Aug 2017 06:08:06 +0000
Message-ID: <28032.rc131827740@nixpkgs.nixlore.dev>
In-Reply-To: <28032.patch.2141086af834@nixpkgs.nixlore.dev>
References: <28032@nixpkgs.nixlore.dev> <28032.patch.2141086af834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28032#discussion_r131827740
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/feedgen/default.nix b/pkgs/development/python-modules/feedgen/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Python module to generate ATOM feeds, RSS feeds and Podcasts.";
> +    downloadPage = https://github.com/lkiesow/python-feedgen/releases;
> +    homepage = https://github.com/lkiesow/python-feedgen;
> +    license = with stdenv.lib.licenses; [ bsd2 lgpl3 ];

Could be simplified as:
`license = with licenses; [ bsd2 lgpl3 ];`
