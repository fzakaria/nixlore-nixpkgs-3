From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: Add sandboxProfile
Date: Thu, 26 Sep 2019 21:58:45 +0000
Message-ID: <69576.rc328844347@nixpkgs.nixlore.dev>
In-Reply-To: <69576.rc328839187@nixpkgs.nixlore.dev>
References: <69576@nixpkgs.nixlore.dev> <69576.rc328839187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69576#discussion_r328844347
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -133,6 +133,9 @@ stdenv.mkDerivation {
>      find $out/share/man \( -name eVim.1 -or -name xxd.1 \) -delete
>    '';
>  
> +  # We rely on the user's Xcode install to build
> +  __noChroot = true;

AIUI `__impureHostDeps` only works if the path exists within a directory defined using the `allowed-impure-host-deps` setting, and I'm rather skeptical that anyone is going to add all of Xcode to that, plus I don't even know if Xcode relies on any system-level binaries that would also need holes punched through (it already seems to require `/usr/bin/tiffutil` to be in the `PATH` for some reason, so I don't know what else is required).

That also wouldn't work if I configure my system such that the developer dir is something other than `/Applications/Xcode.app` either. I suppose I could explicitly set `DEVELOPER_DIR` to `/Library/Developer/CommandLineTools` which is the installation path for the command-line tools version of the build tooling, but I don't know how `xcrun` behaves if that hasn't been installed yet (does it fall back to `/Applications/Xcode.app` or does it prompt the user to install the tools?)

And even if I do manage to find a complete list of holes to request, and expect people to actually modify `allowed-impure-host-deps` to include them, there's no guarantee that Xcode updates won't change the paths that it needs access to.
