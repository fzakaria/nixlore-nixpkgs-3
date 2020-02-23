From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patroni: init at 1.6.4
Date: Sun, 23 Feb 2020 19:21:37 +0000
Message-ID: <80696.rc383030990@nixpkgs.nixlore.dev>
In-Reply-To: <80696.patch.e6c42d374007@nixpkgs.nixlore.dev>
References: <80696@nixpkgs.nixlore.dev> <80696.patch.e6c42d374007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80696#discussion_r383030990
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/patroni/default.nix b/pkgs/servers/sql/patroni/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/zalando/patroni/archive/v${version}.tar.gz";
> +    sha256 = "0a8pzy3sf164byz4wkjcgm6yi45y2rkaf8jvzlhnbq3rdq68pb0x";
> +  };
> +
> +  postPatch = ''
> +    # cdiff renamed to ydiff; remove when patroni source reflects this.

Please put the comments outside the hook.
