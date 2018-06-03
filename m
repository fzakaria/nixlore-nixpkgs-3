From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Sun, 03 Jun 2018 09:46:58 +0000
Message-ID: <41375.rc192583632@nixpkgs.nixlore.dev>
In-Reply-To: <41375.rc192566888@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev> <41375.rc192566888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#discussion_r192583632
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

> The path to the utempter binary is hard-coded (in libutempter itself, not in mosh) to a path that is usually not part of $PATH on other systems. 

Looking at the libutempter source code and derivation, only a _default_ path is hardcoded to `${out}/lib/utempter/utempter` which is in the nix store and will not work on any system.  

But `libutempter` provides an API function `utempter_set_helper()` to set a path to the helper binary. The application must call it to set a path to a setgid version of that helper (or setgid wrapper) because the default path is useless. So you have two options: 

1. patch `mosh` to call `utempter_set_helper()` in a way that works on both NixOS and other systems.

2. patch `libutempter` to look for the helper binary in PATH (or at a sensible location outside the nix store) by default.

The only other nixpkgs package currently using `libutempter` is `guake`. It doesn't do any related patching, so (without having tested it) I assume `utempter` doesn't work with it anyway.  But if you patch `libutempter` please verify that you don't break `guake`.

Anyway, it's up to you to decide if the `utmp` functionality is worth the effort.
