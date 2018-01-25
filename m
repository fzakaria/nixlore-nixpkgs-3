From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: Fixes runtime errors
Date: Thu, 25 Jan 2018 17:36:43 +0000
Message-ID: <34252.rc163914464@nixpkgs.nixlore.dev>
In-Reply-To: <34252.patch.9abc4a550f10@nixpkgs.nixlore.dev>
References: <34252@nixpkgs.nixlore.dev> <34252.patch.9abc4a550f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34252#discussion_r163914464
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
> @@ -96,6 +96,7 @@ pythonPackages.buildPythonApplication {
>        --with-systraydir=$out/xdg/autostart
>        --with-mimedir=$out/etc/cups
>        --enable-policykit
> +      ${stdenv.lib.optionals withQt5 "--enable-qt5 --disable-qt4"}

Should we not always pass `--disable-qt4` because we don't support Qt4.
