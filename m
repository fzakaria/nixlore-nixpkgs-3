From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos cups: support for socket activation [WIP]
Date: Mon, 14 May 2018 18:57:48 +0000
Message-ID: <40491.rc188061646@nixpkgs.nixlore.dev>
In-Reply-To: <40491.patch.b126c999f16e@nixpkgs.nixlore.dev>
References: <40491@nixpkgs.nixlore.dev> <40491.patch.b126c999f16e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40491#discussion_r188061646
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -285,73 +329,85 @@ in
> [...]
> +          # Then, populate it with static files
> +          cd ${rootdir}/etc/cups
> +          for i in *; do
> +            [ ! -e "/var/lib/cups/$i" ] && ln -s "${rootdir}/etc/cups/$i" "/var/lib/cups/$i"
> +          done
> +
> +          #update path reference
> +          [ -L /var/lib/cups/path ] && \

There are many references to `/var/lib/cups`. Can a variable be introduced to eliminate the repetition?
