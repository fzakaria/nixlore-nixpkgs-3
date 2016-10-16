From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frotz: init at 2.44
Date: Sun, 16 Oct 2016 15:12:57 +0000
Message-ID: <19595.rc83553238@nixpkgs.nixlore.dev>
In-Reply-To: <19595.patch.c4efce374112@nixpkgs.nixlore.dev>
References: <19595@nixpkgs.nixlore.dev> <19595.patch.c4efce374112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19595#discussion_r83553238
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/frotz/default.nix b/pkgs/games/frotz/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "0gjkk4gxzqmxfdirrz2lr0bms6l9fc31vkmlywigkbdlh8wxgypp";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace "CC = gcc" "CC=cc" \
> +      --replace "/usr/local" "$out" \
> +      --replace "-lcurses" "-lncurses"

instead of patching, you can also override these variables like this:

```
makeFlags = ''CC=cc PREFIX=$(out) CURSES=-lncurses'';
```
