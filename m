From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Sun, 03 Jun 2018 08:10:04 +0000
Message-ID: <41375.rc192581134@nixpkgs.nixlore.dev>
In-Reply-To: <41375.rc192566888@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev> <41375.rc192566888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#discussion_r192581134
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

The path to the `utempter` binary is hard-coded (in libutempter itself, not in mosh) to a path that is usually not part of $PATH on other systems. So, I _could_ patch libutempter to look in $PATH, and that would work on NixOS, but that again would fail on other systems, because on them the binary would be found on a OS-specific path like `/var/lib/utempter/utempter`, which is  usuallynot found on PATH :/

I fail to see a way that this will work in NixOS and other OSes. The way it currently is, it will work most likely in other OSes, but only if they didn't change the path to the utempter binary on their distribution, and libutempter is installed.
