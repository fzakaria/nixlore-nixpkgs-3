From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indicator-application-gtk3: 12.10.0 -> 12.10.1
Date: Wed, 15 Aug 2018 13:19:30 +0000
Message-ID: <45052.rc210264948@nixpkgs.nixlore.dev>
In-Reply-To: <45052.patch.3a73518a2877@nixpkgs.nixlore.dev>
References: <45052@nixpkgs.nixlore.dev> <45052.patch.3a73518a2877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45052#discussion_r210264948
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/indicator-application/gtk3.nix b/pkgs/development/libraries/indicator-application/gtk3.nix
> @@ -1,39 +1,36 @@
> [...]
> +    substituteInPlace data/Makefile.am \
> +      --replace "/etc/xdg/autostart" "$out/etc/xdg/autostart"
> +
> +    substituteInPlace src/Makefile.am \
>        --replace 'applicationlibdir = $(INDICATORDIR)' "applicationlibdir = $out/lib"
> +
> +    substituteInPlace configure.ac \
> +      --replace 'SYSTEMD_USERDIR=`$PKG_CONFIG --variable=systemduserunitdir systemd`' 'SYSTEMD_USERDIR="$out/lib/systemd/user"'

Can you try setting the `PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "$(out)/lib/systemd/user";` attribute in the expression?
