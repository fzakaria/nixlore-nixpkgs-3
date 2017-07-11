From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Tue, 11 Jul 2017 13:23:20 +0000
Message-ID: <26924.rc126686231@nixpkgs.nixlore.dev>
In-Reply-To: <26924.patch.54be67dbd03b@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev> <26924.patch.54be67dbd03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#discussion_r126686231
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/launcher/default.nix b/pkgs/development/pharo/launcher/default.nix
> @@ -52,7 +51,7 @@ stdenv.mkDerivation rec {
>       secs=5
>       echo -n "Running headless Pharo for $secs seconds to check for a crash... "
>       timeout $secs \
> -       ${pharo-vm}/bin/pharo-vm-nox PharoLauncher.image --no-quit eval 'true'
> +       "${pharo}/bin/pharo" -nodisplay PharoLauncher.image --no-quit eval 'true'

Possible minor typo: At least on my machine, `pharo` complains about the `-nodisplay` argument, using two dashes (`--nodisplay`) does the trick.
