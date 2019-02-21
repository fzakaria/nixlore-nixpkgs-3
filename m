From: "hhm0" <hhm0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: init at 0.8.0
Date: Thu, 21 Feb 2019 04:01:39 +0000
Message-ID: <55367.rc258772810@nixpkgs.nixlore.dev>
In-Reply-To: <55367.rc257537042@nixpkgs.nixlore.dev>
References: <55367@nixpkgs.nixlore.dev> <55367.rc257537042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55367#discussion_r258772810
X-GitHub-Login: hhm0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/toybox/default.nix b/pkgs/tools/misc/toybox/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Lightweight implementation of some Unix command line utilities";
> +    homepage = "http://landley.net/toybox/";
> +    license = licenses.bsd0;
> +    platforms = with platforms; linux ++ darwin ++ freebsd;
> +    maintainers = [ maintainers.hhm ];
> +    priority = 10;

`nixos-rebuild` uses `toybox`'s utils if it has the same priority as coreutils. Before version 0.8.0, `toybox`'s `mktemp` did not have the `-t` flag, which was causing `nixos-rebuild` to fail. `nixos-rebuild` may work with 0.8.0 (did not have chance to test yet), but figured I should set a lower priority just in case there are still some errors with core Nix(OS) tools (ideally I suppose perhaps `nixos-rebuild` should explicitly depend on GNU `coreutils`?), although the user can do this manually too.
