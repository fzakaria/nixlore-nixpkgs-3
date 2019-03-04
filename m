From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 239.20190219 -> 241.20190221
Date: Mon, 04 Mar 2019 11:38:01 +0000
Message-ID: <56184.rc262023809@nixpkgs.nixlore.dev>
In-Reply-To: <56184.rc260881101@nixpkgs.nixlore.dev>
References: <56184@nixpkgs.nixlore.dev> <56184.rc260881101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56184#discussion_r262023809
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -54,6 +35,8 @@ in stdenv.mkDerivation rec {
>        coreutils # meson calls date, stat etc.
>        glibcLocales
>        patchelf getent m4
> +
> +      (buildPackages.python3Packages.python.withPackages ( ps: with ps; [ python3Packages.lxml ]))

Or just `buildPackages.python3.withPackages (ps: [ps.lxml])`?
