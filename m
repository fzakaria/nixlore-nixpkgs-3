From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cquery: init at 2018-03-25
Date: Tue, 27 Mar 2018 05:39:11 +0000
Message-ID: <37890.rc177312622@nixpkgs.nixlore.dev>
In-Reply-To: <37890.rc177245342@nixpkgs.nixlore.dev>
References: <37890@nixpkgs.nixlore.dev> <37890.rc177245342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37890#discussion_r177312622
X-GitHub-Login: tobim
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

Sorry I did not test for that. I think it would be best to patch that upstream. I could use jd to merge the options in the meantime, but that would be pretty hacky...

NIX_CFLAGS_COMPILE contains thing that are only needed during build time, so I don't think that should be used.
See my other reply regarding NIX_CXXSTDLIB_COMPILE.

Btw, thank you for taking a look.
