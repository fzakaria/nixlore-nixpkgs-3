From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: fix clipboard for non-ASCII characters
Date: Tue, 22 Jan 2019 18:02:23 +0000
Message-ID: <54113.rc249896214@nixpkgs.nixlore.dev>
In-Reply-To: <54113.rc249708247@nixpkgs.nixlore.dev>
References: <54113@nixpkgs.nixlore.dev> <54113.rc249708247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54113#discussion_r249896214
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -26,6 +26,9 @@ let
>      substituteInPlace $out/sesman.ini \
>        --replace LogFile=xrdp-sesman.log LogFile=/dev/null \
>        --replace EnableSyslog=1 EnableSyslog=0
> +
> +    # Ensure that clipboard works for non-ASCII characters
> +    sed -i -e '/.*SessionVariables.*/ a\'$'\n'"LANG=${config.i18n.defaultLocale}"'$\n'"LOCALE_ARCHIVE=${config.i18n.glibcLocales}/lib/locale/locale-archive;" $out/sesman.ini

Done
