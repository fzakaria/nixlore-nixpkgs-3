From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome-4.0: Add optional hicolor-icon-theme for theme support
Date: Fri, 17 Feb 2017 17:30:03 +0000
Message-ID: <22888.c280714175@nixpkgs.nixlore.dev>
In-Reply-To: <22888@nixpkgs.nixlore.dev>
References: <22888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22888#issuecomment-280714175
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's strange that it helped you before, and not sure adding the theme to inputs will actually help -- depends on how awesome finds the theme. Have you tested it in a VM? It may work on your host machine because `hicolor_icon_theme` is already pulled by something into the system environment. To test in a VM write a very minimal NixOS configuration which uses awesome and run:

> NIXOS_CONFIG=$PWD/test-config.nix nixos-rebuild build-vm

On February 17, 2017 8:14:01 PM GMT+03:00, ndowens <notifications@github.com> wrote:
>ndowens commented on this pull request.
>
>
>
>>  }:
>
>-let
>-  version = "4.0";
>-in with luaPackages;
>+assert enableHicolorTheme -> hicolor_icon_theme !=null;
>
>@abbradar I think I did what you wanted me to do, by adding it through
>++ optional
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/22888#discussion_r101802695

--
Nikolay.
