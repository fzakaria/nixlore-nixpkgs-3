From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cquery: init at 2018-03-25
Date: Tue, 27 Mar 2018 13:18:56 +0000
Message-ID: <37890.rc177419834@nixpkgs.nixlore.dev>
In-Reply-To: <37890.rc177245342@nixpkgs.nixlore.dev>
References: <37890@nixpkgs.nixlore.dev> <37890.rc177245342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37890#discussion_r177419834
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

I would argue that if a ```compile_commands.json``` does not contain include paths to zlib if its header is included in your compilation unit, then the compilation database is wrong.
Even though the path to ```/usr/include``` is added automatically on other systems does not make it right. 
There are better ways to do this, for example cmake solves this through ```CMAKE_MODULES_PATH``` and the ```findXXX.cmake``` modules. 
I must admit that classic ```./configure; make; make install``` style build systems can't easily do that, and getting those dependencies from the ```NIX_CFLAGS_COMPILE``` field would be a viable workaround.
