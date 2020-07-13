From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MangoHud
Date: Mon, 13 Jul 2020 00:33:14 +0000
Message-ID: <84686.c657300995@nixpkgs.nixlore.dev>
In-Reply-To: <84686@nixpkgs.nixlore.dev>
References: <84686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84686#issuecomment-657300995
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ZerataX That seems like a reasonable solution, although it is a little bit hackish. I'm running into a similar issue with [vkBasalt](https://github.com/NixOS/nixpkgs/pull/92401), and it's not really clear what the best approach is.

@jtojnar recommended keeping the two builds separate for vkBasalt. However, to ensure we can install both builds we would have to do extra patching, and use separate names for the 32bit and 64bit build. Users might also expect to have both builds in one package like on other distros.

I'm leaning towards something like this or like what I've done in my [NUR repo for vkBasalt](https://github.com/MetaDark/nur-packages/blob/fbaebd0f88c265de8d6a4d9aa4163a0d4cb7e4f7/pkgs/tools/graphics/vkBasalt/default.nix#L30-L34).
