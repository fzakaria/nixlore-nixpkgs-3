From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indicator-application-gtk3: 12.10.0 -> 12.10.1
Date: Wed, 15 Aug 2018 13:28:42 +0000
Message-ID: <45052.rc210267720@nixpkgs.nixlore.dev>
In-Reply-To: <45052.patch.3a73518a2877@nixpkgs.nixlore.dev>
References: <45052@nixpkgs.nixlore.dev> <45052.patch.3a73518a2877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45052#discussion_r210267720
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/indicator-application/gtk3.nix b/pkgs/development/libraries/indicator-application/gtk3.nix
> @@ -1,39 +1,36 @@
> [...]
> -        --replace /usr/bin/file ${file}/bin/file
> -    done
> -    substituteInPlace src/Makefile.in \
> +    substituteInPlace data/Makefile.am \
> +      --replace "/etc/xdg/autostart" "$out/etc/xdg/autostart"
> +
> +    substituteInPlace src/Makefile.am \
>        --replace 'applicationlibdir = $(INDICATORDIR)' "applicationlibdir = $out/lib"

Same here with `PKG_CONFIG_INDICATOR3_0_4_INDICATORDIR`
