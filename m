From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] unixtools refactor
Date: Mon, 09 Jul 2018 16:49:18 +0000
Message-ID: <43259.rc201072658@nixpkgs.nixlore.dev>
In-Reply-To: <43259.rc201071838@nixpkgs.nixlore.dev>
References: <43259@nixpkgs.nixlore.dev> <43259.rc201071838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43259#discussion_r201072658
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
> @@ -23,12 +24,17 @@ stdenv.mkDerivation rec {
> [...]
> +  '' else null;
> +
>    meta = {
>      homepage = https://gitlab.com/procps-ng/procps;
>      description = "Utilities that give information about processes using the /proc filesystem";
>      priority = 10; # less than coreutils, which also provides "kill" and "uptime"
>      license = lib.licenses.gpl2;
> -    platforms = lib.platforms.linux ++ lib.platforms.cygwin;

It's like 95% linux-only. Not sure if it's worth moving just for that?
