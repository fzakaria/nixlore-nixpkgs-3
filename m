From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Fri, 21 Aug 2020 20:46:47 +0000
Message-ID: <49413.rc474955994@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473928563@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473928563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r474955994
X-GitHub-Login: midchildan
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

I added a comment, so hopefully it's more clear now. I kept the relative paths though, because there are so many relative paths in the `postInstall` script, and I thought prefixing every one of them with `$out/lib/node_modules/EPGStation` would add a lot of noise.
