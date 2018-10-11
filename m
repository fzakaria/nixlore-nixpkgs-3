From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Thu, 11 Oct 2018 19:30:18 +0000
Message-ID: <48180.rc224576408@nixpkgs.nixlore.dev>
In-Reply-To: <48180.rc224435290@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev> <48180.rc224435290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#discussion_r224576408
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -1,121 +1,220 @@
> [...]
> -  buildInputs = [ ncurses libffi libxml2 zlib ];
> +  buildInputs = [
> +    openssl
> +    ncurses
> +    libffi
> +    libxml2
> +    zlib
> +  ];

I prefer one line per dep. because it is more scalable and nicer on diffs and merges. I usually change that when I make a change in a line, since that line will then show up in the dep anyways and figuring out what exactly changed will be a bit of a problem either way. If you prefer the other style, I can change it back.
