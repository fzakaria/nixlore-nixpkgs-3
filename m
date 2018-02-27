From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpv: fix lua library paths and clean up
Date: Tue, 27 Feb 2018 23:51:53 +0000
Message-ID: <35885.rc171105578@nixpkgs.nixlore.dev>
In-Reply-To: <35885.rc171012100@nixpkgs.nixlore.dev>
References: <35885@nixpkgs.nixlore.dev> <35885.rc171012100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35885#discussion_r171105578
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16541,11 +16541,16 @@ with pkgs;
> [...]
> +    libva      = libva-full;
> +    waylandSupport     = stdenv.isLinux;
> +    alsaSupport        = !stdenv.isDarwin;
> +    pulseSupport       = !stdenv.isDarwin;
> +    rubberbandSupport  = !stdenv.isDarwin;
> +    dvdreadSupport     = !stdenv.isDarwin;
> +    dvdnavSupport      = !stdenv.isDarwin;
> +    drmSupport         = !stdenv.isDarwin;

Only if the variable is null, which is not the case.
Does `why-depends` only show the first match?

```console
$ nix-repl> ({ a ? true }: a) { a = false; }
false
```
