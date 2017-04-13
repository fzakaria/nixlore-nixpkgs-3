From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added macOS compatibility to portmidi-3.17
Date: Thu, 13 Apr 2017 22:11:29 +0000
Message-ID: <24855.rc111498178@nixpkgs.nixlore.dev>
In-Reply-To: <24855.patch.730a93a6aede@nixpkgs.nixlore.dev>
References: <24855@nixpkgs.nixlore.dev> <24855.patch.730a93a6aede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24855#discussion_r111498178
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portmidi/default.nix b/pkgs/development/libraries/portmidi/default.nix
> @@ -23,11 +25,11 @@ stdenv.mkDerivation rec {
> [...]
>    # XXX: This is to deactivate Java support.
> -  patches = stdenv.lib.singleton (fetchurl rec {
> +  patches = singleton (fetchurl rec {
>      url = "https://raw.github.com/Rogentos/argent-gentoo/master/media-libs/"
>          + "portmidi/files/portmidi-217-cmake-libdir-java-opts.patch";
>      sha256 = "1jbjwan61iqq9fqfpq2a4fd30k3clg7a6j0gfgsw87r8c76kqf6h";
> -  });
> +  }) ++ optional stdenv.isDarwin ./darwin.patch;

Looks like you forgot to commit this file

```
error: getting status of ‘/nix/store/hljk2wdrny0rzdx9krl1zrqh2disv0ha-git-export/pkgs/development/libraries/portmidi/darwin.patch’: No such file or directory
```
