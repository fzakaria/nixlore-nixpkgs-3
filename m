From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Report undeclared gio-unix-2.0 upstream
Date: Mon, 20 Jan 2020 20:57:01 +0000
Message-ID: <36468.c576427887@nixpkgs.nixlore.dev>
In-Reply-To: <36468@nixpkgs.nixlore.dev>
References: <36468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36468#issuecomment-576427887
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found in [#77979 (comment)](https://github.com/NixOS/nixpkgs/pull/77979#discussion_r368708826) how
> 
> ```nix
> {
>   mesonFlags = [
>     # TODO: https://github.com/NixOS/nixpkgs/issues/36468
>     "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
>   ];
> }
> ```
> 
> can be used instead of `NIX_CFLAGS_COMPILE`, which I think is superior and we should switch to it for `meson` based builds because
> 
>     * that way all parts of meson can see the flag, passing it to potentially more places than we do with our low-level hack
> 
>     * the flag shows up in the build logs, making it clear what's happening

Thanks :heart:
