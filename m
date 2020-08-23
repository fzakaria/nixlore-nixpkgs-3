From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sun, 23 Aug 2020 09:33:49 +0000
Message-ID: <49413.rc475196481@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473928563@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473928563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475196481
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    npm run build
> +
> +    mv config/{enc.sh,enc.js} $out/libexec
> +    mv LICENSE Readme.md $out/share/doc/epgstation
> +    mv doc/* $out/share/doc/epgstation
> +    rm -r config data doc logs recorded thumbnail
> +
> +    ln -sfT /etc/epgstation config

I would still like the comment to mention that the comment is dangling at creation time and only becomes valid once the module is activated, since that would otherwise trip me up when reading it the first time.

Ideally the package would also have a disclaimer that explains that it should be used with the module, but I'm not sure how we could do that.
