From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock-fancy: Fix wrong path to mktemp
Date: Sun, 22 Mar 2020 02:30:50 +0000
Message-ID: <83083.rc396047793@nixpkgs.nixlore.dev>
In-Reply-To: <83083.patch.accabd163ee8@nixpkgs.nixlore.dev>
References: <83083@nixpkgs.nixlore.dev> <83083.patch.accabd163ee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83083#discussion_r396047793
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/lock-fancy.nix b/pkgs/applications/window-managers/i3/lock-fancy.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>      sha256 = "00lqsvz1knb8iqy8lnkn3sf4c2c4nzb0smky63qf48m8za5aw9b1";
>    };
>    patchPhase = ''
> -    sed -i -e "s|(mktemp)|(${coreutils}/bin/mktemp)|" i3lock-fancy
> +    sed -i -e "s|(mktemp|(${coreutils}/bin/mktemp|" i3lock-fancy

why don't you just do the following:
```suggestion
    sed -i -e "s|mktemp|${coreutils}/bin/mktemp|" i3lock-fancy
```
