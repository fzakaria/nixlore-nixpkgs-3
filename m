From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locale support in nix-shell --pure
Date: Wed, 20 Dec 2017 08:23:17 +0000
Message-ID: <32848.c352996476@nixpkgs.nixlore.dev>
In-Reply-To: <32848@nixpkgs.nixlore.dev>
References: <32848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32848#issuecomment-352996476
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linuxes you can do this:
```
$ nix-shell --pure -p glibcLocales
$ LC_NUMERIC=en_US printf "%s %'.f\n" "10" "20"
10 20
```
