From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 239.20190219 -> 241.20190221
Date: Fri, 22 Feb 2019 08:54:41 +0000
Message-ID: <56184.rc259256534@nixpkgs.nixlore.dev>
In-Reply-To: <56184.patch.3ddc61f17291@nixpkgs.nixlore.dev>
References: <56184@nixpkgs.nixlore.dev> <56184.patch.3ddc61f17291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56184#discussion_r259256534
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -54,6 +35,8 @@ in stdenv.mkDerivation rec {
>        coreutils # meson calls date, stat etc.
>        glibcLocales
>        patchelf getent m4
> +
> +      (python3Packages.python.withPackages ( ps: with ps; [ python3Packages.lxml ]))

I should have a look if splicing works as expected in the cross-compiling case. However I think it only did not work before because the python env was stringified into `preConfigure`.
