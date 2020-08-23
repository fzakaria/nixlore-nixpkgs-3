From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sun, 23 Aug 2020 16:31:25 +0000
Message-ID: <49413.rc475238841@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473928563@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473928563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475238841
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

For human-readable output:

```sh
curl -sSfL https://raw.githubusercontent.com/NixOS/nixpkgs/ac0afb5910da5f33d0bbcebd107bfc406a7d8444/pkgs/applications/video/epgstation/epgstation.1 | nroff -mdoc | less
```
