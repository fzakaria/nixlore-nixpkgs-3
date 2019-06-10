From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xvfb_run: fix hash
Date: Mon, 10 Jun 2019 11:37:45 +0000
Message-ID: <62926.rc291977098@nixpkgs.nixlore.dev>
In-Reply-To: <62926.patch.5cc47dc5df76@nixpkgs.nixlore.dev>
References: <62926@nixpkgs.nixlore.dev> <62926.patch.5cc47dc5df76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62926#discussion_r291977098
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
> @@ -2,8 +2,9 @@
>  , xauth, utillinux, which, fontsConf, gawk, coreutils }:
>  let
>    xvfb_run = fetchurl {
> -    url = https://projects.archlinux.org/svntogit/packages.git/plain/trunk/xvfb-run?h=packages/xorg-server;
> -    sha256 = "1f9mrhqy0l72i3674n98bqlq9a10h0rh9qfjiwvivz3hjhq5c0gz";
> +    # https://git.archlinux.org/svntogit/packages.git/?h=packages/xorg-server

```suggestion
    name = "xvfb-run";
    # https://git.archlinux.org/svntogit/packages.git/?h=packages/xorg-server
```
