From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: Add sandboxProfile
Date: Thu, 26 Sep 2019 22:56:54 +0000
Message-ID: <69576.rc328858354@nixpkgs.nixlore.dev>
In-Reply-To: <69576.rc328839187@nixpkgs.nixlore.dev>
References: <69576@nixpkgs.nixlore.dev> <69576.rc328839187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69576#discussion_r328858354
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

In an initial test, allowing full filesystem access as well as `mach-lookup` allows it to build. I will continue exploring this tonight as to what I can reasonably lock down (e.g. blocking homebrew deps seems like a good idea).

The Console does show a few blocked calls to `fsctl` and `iokit-open`. I don't know if I should just ignore those or allow them, since I don't know what's going on (the `iokit-open` calls have to do with nibs, I'm assuming it's trying to use the GPU for something; no idea about `fsctl`, the target there is `0x682f` but I can't figure out what that corresponds to; the 0x68 prefix at least used to apply to HFS volumes but I can't find anything for 0x47 and most of the 0x68 definitions disappeared in a more recent version of xnu.). I'm tempted to go ahead and allow them since I don't think they're doing anything harmful, but the build does seem to work with them blocked.
