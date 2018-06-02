From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Sat, 02 Jun 2018 20:34:35 +0000
Message-ID: <41375.rc192569777@nixpkgs.nixlore.dev>
In-Reply-To: <41375.rc192566888@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev> <41375.rc192566888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#discussion_r192569777
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libutempter/default.nix b/pkgs/development/libraries/libutempter/default.nix
> @@ -26,6 +27,17 @@ stdenv.mkDerivation rec {
>  
>    meta = {
>      description = "Interface for terminal emulators such as screen and xterm to record user sessions to utmp and wtmp files";
> +    longDescription = ''
> +    Requires a wrapper to work.

I have thought about this and I think it has more implications than just documentation.

You see, I'm patching the path of utempter from `/var/lib/utempter/utempter` to `/run/wrappers/bin/utempter`. So, as it currently stands, there would be a file with that path required, no matter if on NixOS or any other operating system.

So this might break other systems that had `/var/lib/utempter/utempter` present, maybe as part of the original operating system.
So I guess, I should also make another modification that this path is only patched for NixOs targets. Would this be the preferred way to go?
