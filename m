From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclreadline: init at 2.3.8
Date: Sun, 06 Dec 2020 22:32:27 +0000
Message-ID: <66830.rc537139095@nixpkgs.nixlore.dev>
In-Reply-To: <66830.rc537133119@nixpkgs.nixlore.dev>
References: <66830@nixpkgs.nixlore.dev> <66830.rc537133119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66830#discussion_r537139095
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tclreadline/default.nix b/pkgs/development/interpreters/tclreadline/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  # The provided makefile leaves a wrong reference to /build/ in RPATH,
> +  # so we fix it after checking that everything is also present in $out
> +  preFixup = stdenv.lib.optionalString stdenv.isLinux ''
> +    needed_libraries=$(ls .libs | grep '\.\(so\|la\)$')
> +    for lib in $needed_libraries; do
> +      if ls $out/lib | grep "$lib"; then
> +        : # The library was correctly installed
> +      else

Cool! I didn't know you could use `!` outside `[ ]`. Fixed.
