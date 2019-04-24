From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge 1.1.3-1 goroutine abort on main start
Date: Wed, 24 Apr 2019 12:59:12 +0000
Message-ID: <60079.c486218092@nixpkgs.nixlore.dev>
In-Reply-To: <60079@nixpkgs.nixlore.dev>
References: <60079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60079#issuecomment-486218092
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I can't reproduce the issue with version [1.1.3-1](https://raw.githubusercontent.com/NixOS/nixpkgs/a8fccc2dd45727cdc3c33c42ff27424756953271/pkgs/applications/networking/protonmail-bridge/default.nix) or version [1.1.4-1](https://raw.githubusercontent.com/NixOS/nixpkgs/19c7e621f5d9d60cf9ffdd8681abbe6825e996ff/pkgs/applications/networking/protonmail-bridge/default.nix). :neutral_face:

I'm not familiar with Go errors, but it seems to come from the locales, however I have options similar to yours. (LC_ALL empty and LANG set to `en_US.UTF-8`)

`locale` output
```console
$ locale
LANG=en_US.UTF-8
LC_CTYPE="en_US.UTF-8"
LC_NUMERIC="en_US.UTF-8"
LC_TIME="en_US.UTF-8"
LC_COLLATE="en_US.UTF-8"
LC_MONETARY="en_US.UTF-8"
LC_MESSAGES="en_US.UTF-8"
LC_PAPER="en_US.UTF-8"
LC_NAME="en_US.UTF-8"
LC_ADDRESS="en_US.UTF-8"
LC_TELEPHONE="en_US.UTF-8"
LC_MEASUREMENT="en_US.UTF-8"
LC_IDENTIFICATION="en_US.UTF-8"
LC_ALL=
```
I lack any idea of solutions :neutral_face:
