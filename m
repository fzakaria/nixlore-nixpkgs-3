From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] [WIP] Build nixpkgs with gcc 8 by default
Date: Wed, 16 Jan 2019 17:19:33 +0000
Message-ID: <53760.rc248374934@nixpkgs.nixlore.dev>
In-Reply-To: <53760.patch.6a5d713a3219@nixpkgs.nixlore.dev>
References: <53760@nixpkgs.nixlore.dev> <53760.patch.6a5d713a3219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53760#discussion_r248374934
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
> @@ -35,7 +35,6 @@ stdenv.mkDerivation rec {
>      "MAN3DIR=$(man)/share/man/man3"
>      "MAN5DIR=$(man)/share/man/man5"
>      "MAN8DIR=$(man)/share/man/man8"
> -    "PYSITEDIR=$(py)/${python.sitePackages}"

You can use `PYTHONLIBDIR`: https://github.com/SELinuxProject/selinux/blob/dc3d9c6d7173354cc4caf225ce75c41239cf47bd/libselinux/src/Makefile#L17
