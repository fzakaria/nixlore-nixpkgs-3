From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Switch to Nix 2.0
Date: Fri, 09 Feb 2018 16:17:35 +0000
Message-ID: <34636.rc167273899@nixpkgs.nixlore.dev>
In-Reply-To: <34636.patch.da702a4034a1@nixpkgs.nixlore.dev>
References: <34636@nixpkgs.nixlore.dev> <34636.patch.da702a4034a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34636#discussion_r167273899
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-enter.sh b/nixos/modules/installer/tools/nixos-enter.sh
> @@ -0,0 +1,60 @@
> [...]
> +fi
> +
> +mkdir -m 0755 -p "$mountPoint/dev"
> +mount --rbind /dev "$mountPoint/dev"
> +
> +# Run the activation script. Set $LOCALE_ARCHIVE to supress some Perl locale warnings.
> +LOCALE_ARCHIVE=$system/sw/lib/locale/locale-archive chroot "$mountPoint" "$system/activate" >&2 || true
> +

Bind mounting `/etc/resolv.conf` would be nice to have, if this tool is supposed to be a general-purpose tool.
