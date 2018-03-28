From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cquery: init at 2018-03-25
Date: Wed, 28 Mar 2018 02:31:22 +0000
Message-ID: <37890.rc177624558@nixpkgs.nixlore.dev>
In-Reply-To: <37890.rc177245342@nixpkgs.nixlore.dev>
References: <37890@nixpkgs.nixlore.dev> <37890.rc177245342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37890#discussion_r177624558
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cquery/default.nix b/pkgs/development/tools/misc/cquery/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  postFixup = ''
> +    # We need to tell cquery where to find the standard library headers.
> +
> +    args="\"-isystem\", \"${if (stdenv.hostPlatform.libc == "glibc") then stdenv.cc.libc.dev else stdenv.cc.libc}/include\""
> +    args+=", \"-isystem\", \"${llvmPackages.libcxx}/include/c++/v1\""
> +
> +    wrapProgram $out/bin/cquery \
> +      --add-flags "'"'--init={"extraClangArguments": ['"''${args}"']}'"'"

But no real-life project does this correct completely. Take a look at neovim, systemd or llvm - these where just the first random three project I checked. Usually most projects just check if a header file can be found, but do not bother to add the full path - this would require either a cmake module or a pkgconfig file. Not every library/distribution provides this, sometimes they are even broken, that's why many projects add fallbacks to their build system.
