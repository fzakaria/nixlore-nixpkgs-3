From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cups: Fix Unable to encrypt connection:
Date: Thu, 14 Feb 2019 19:46:58 +0000
Message-ID: <55517.rc256985371@nixpkgs.nixlore.dev>
In-Reply-To: <55517.rc256982961@nixpkgs.nixlore.dev>
References: <55517@nixpkgs.nixlore.dev> <55517.rc256982961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55517#discussion_r256985371
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -334,6 +334,10 @@ in
>                [ ! -e "/var/lib/cups/$i" ] && ln -s "${rootdir}/etc/cups/$i" "/var/lib/cups/$i"
>              done
>  
> +            # While cups will automatically create self-signed certificates if accessed via TLS,
> +            # this directory to store the certificates needs to be created manually.
> +            mkdir -m 0700 -p /var/lib/cups/ssl

Agreed, I wrongly interpreted the lines above for moving `/etc/cups` to `/var/lib/cups` to interfere with `/var/ib/cups/ssl`, but I was wrong. Moved up.
