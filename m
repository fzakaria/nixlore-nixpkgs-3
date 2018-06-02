From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Sat, 02 Jun 2018 21:10:53 +0000
Message-ID: <41375.rc192570567@nixpkgs.nixlore.dev>
In-Reply-To: <41375.rc192566888@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev> <41375.rc192566888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#discussion_r192570567
X-GitHub-Login: xeji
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

> You see, I'm patching the path of utempter from /var/lib/utempter/utempter to /run/wrappers/bin/utempter. 

Correct, I missed that. `libutempter` should not be patched at all. nixpkgs packages must be self-contained and work on all supported systems (NixOs or other) without any implicit assumptions like the existence of such wrappers.

> So I guess, I should also make another modification that this path is only patched for NixOs targets. Would this be the preferred way to go?

No, as explained above. But maybe you can patch `mosh` to search for `utempter` in `PATH`. That would work on both NixOS and non-nixOS systems: on NixOS systems, `/run/wrappers/bin` is in PATH, and on non-NixOS systems the user can add a setgit'd copy of utempter to their PATH. But you need to be able to install and use the `mosh` package with or without the corresponding module.
