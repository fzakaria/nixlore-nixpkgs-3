From: "jcbrand" <jcbrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hash mismatch for jmtpfs
Date: Sun, 19 Jul 2015 00:33:05 +0000
Message-ID: <8857.c122608400@nixpkgs.nixlore.dev>
In-Reply-To: <8857@nixpkgs.nixlore.dev>
References: <8857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8857#issuecomment-122608400
X-GitHub-Login: jcbrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys, thanks but I still get the error.

Here is my version:

> jc@sundew-02:22:~ (master)$ nixos-version
> 14.12.788.9172c7d (Caterpillar)

And here's what happens when I run `nixos-rebuild`:

> [root@sundew:/home/jc]# nixos-rebuild switch --upgrade
> Wide character in print at /nix/store/169sqhprai8bd7apkpisd868sqvb6h1l-nix-1.8/bin/nix-pull line 55.
> fetching list of Nix archives at ‘https://nixos.org/releases/nixos/14.12/nixos-14.12.794.5507250/MANIFEST.bz2’...
>  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                 Dload  Upload   Total   Spent    Left  Speed
> 100 5737k  100 5737k    0     0  2066k      0  0:00:02  0:00:02 --:--:-- 2066k

removed log output

> trying https://github.com/JasonFerrara/jmtpfs/archive/v0.5.zip
> % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                Dload  Upload   Total   Spent    Left  Speed
> 100   122    0   122    0     0    230      0 --:--:-- --:--:-- --:--:--   257
> 100  168k    0  168k    0     0   120k      0 --:--:--  0:00:01 --:--:--  629k
> output path ‘/nix/store/xz3rr4rp5w7jgaqba7kpxmyc9lp8ym03-v0.5.zip’ should have sha256 hash ‘09fw4g350mjz1mnga7ws5nvnsnfzs8s7cscl300mas1m9s6vmhz6’,+
> cannot build derivation ‘/nix/store/4f997pmmmxn39cw1n780axz57azcra74-jmtpfs-0.5.drv’: 1 dependencies couldn't be built
> cannot build derivation ‘/nix/store/aiv9ls59rj0hqfq27q9la40dgqmfyjgg-system-path.drv’: 1 dependencies couldn't be built
> cannot build derivation ‘/nix/store/7si9272hbhp9gbr7mfmrbp6zakx382dm-nixos-14.12.794.5507250.drv’: 1 dependencies couldn't be built
> error: build of ‘/nix/store/7si9272hbhp9gbr7mfmrbp6zakx382dm-nixos-14.12.794.5507250.drv’ failed
