From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xvfb_run: fix hash
Date: Mon, 10 Jun 2019 08:41:58 +0000
Message-ID: <62926.rc291926146@nixpkgs.nixlore.dev>
In-Reply-To: <62926.patch.5cc47dc5df76@nixpkgs.nixlore.dev>
References: <62926@nixpkgs.nixlore.dev> <62926.patch.5cc47dc5df76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62926#discussion_r291926146
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
> @@ -3,7 +3,7 @@
>  let
>    xvfb_run = fetchurl {
>      url = https://projects.archlinux.org/svntogit/packages.git/plain/trunk/xvfb-run?h=packages/xorg-server;

Could you also pin the package so this does not repeat in the future:

```suggestion
    # https://git.archlinux.org/svntogit/packages.git/?h=packages/xorg-server
    url = https://git.archlinux.org/svntogit/packages.git/plain/trunk/xvfb-run?h=packages/xorg-server&id=9cb733cefa92af3fca608fb051d5251160c9bbff;
```
