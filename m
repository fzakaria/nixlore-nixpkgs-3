From: "jqueiroz" <jqueiroz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-fancy: unstable-2017-12-14 -> unstable-2018-08-27
Date: Mon, 08 Oct 2018 16:20:21 +0000
Message-ID: <47974.rc223423036@nixpkgs.nixlore.dev>
In-Reply-To: <47974.rc223403682@nixpkgs.nixlore.dev>
References: <47974@nixpkgs.nixlore.dev> <47974.rc223403682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47974#discussion_r223423036
X-GitHub-Login: jqueiroz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/lock-fancy.nix b/pkgs/applications/window-managers/i3/lock-fancy.nix
> @@ -3,32 +3,33 @@
> [...]
> -    sed -i -e "s| awk | ${gawk}/bin/awk |" lock
> -    sed -i -e "s|i3lock -i |${i3lock-color}/bin/i3lock-color -i |" lock
> -    sed -i -e 's|icon="$scriptpath/icons/lockdark.png"|icon="'$out'/share/i3lock-fancy/icons/lockdark.png"|' lock
> -    sed -i -e 's|icon="$scriptpath/icons/lock.png"|icon="'$out'/share/i3lock-fancy/icons/lock.png"|' lock
> -    sed -i -e "s|getopt |${getopt}/bin/getopt |" lock
> -    sed -i -e "s|fc-match |${fontconfig.bin}/bin/fc-match |" lock
> -    sed -i -e "s|shot=(import -window root)|shot=(${scrot}/bin/scrot -z)|" lock
> +    sed -i -e "s|(mktemp)|(${coreutils}/bin/mktemp)|" i3lock-fancy

Thanks for the suggestion, that would indeed be much better :)

I will make the improvements later today.
