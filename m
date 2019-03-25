From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20180629 -> 20190324
Date: Mon, 25 Mar 2019 21:44:58 +0000
Message-ID: <58215.rc268865107@nixpkgs.nixlore.dev>
In-Reply-To: <58215.rc268846750@nixpkgs.nixlore.dev>
References: <58215@nixpkgs.nixlore.dev> <58215.rc268846750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58215#discussion_r268865107
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
> @@ -21,63 +22,26 @@ in stdenv.mkDerivation {
> [...]
> -      substituteInPlace $xmlFile \
> -        --replace "http://www.oasis-open.org/docbook/xml/4.4/docbookx.dtd" "${docbook_xml_dtd_44}/xml/dtd/docbook/docbookx.dtd"
> -    done
> -  '';
> +  # ninfod cannot be build with nettle yet:
> +  patches = [ ./build-ninfod-with-openssl.patch ./tracepath-fix-build-with-musl.patch ]
> +    # Avoid an unnecessary build time dependency on systemd:
> +    ++ optional withSystemd [ ./use-systemd.patch ];

Normally not, it only seemed inconvenient for cross-compiling (required building a lot of additional paths on my system), especially for projects which do not use `systemd` but I guess they would override it anyway. I agree that the custom patch isn't a good solution. Would you mind if I just dropped all unit files for now? I guess their use is limited, especially as long as we do not have a NixOS module for it.

I'd also be interested to hear your opinion on the Japanese translations (share/locale/ja/LC_MESSAGES/iputils.mo) - should we keep them or also ignore them for now?

Edit: On the other hand we probably do not care about closure sizes that much (it is a minimal difference ~13%). I'm also fine with including everything by default - `systemd` and `gettext` can still be overridden easily, if necessary.
