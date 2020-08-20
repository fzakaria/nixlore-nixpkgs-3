From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Thu, 20 Aug 2020 12:22:17 +0000
Message-ID: <49413.rc473928563@nixpkgs.nixlore.dev>
In-Reply-To: <49413.patch.36c16fa7e310@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.patch.36c16fa7e310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r473928563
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

Does this work? Looks like it tries to link to the global `/etc`.
