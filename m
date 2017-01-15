From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: 1.13 -> 1.14.1
Date: Sun, 15 Jan 2017 16:41:42 +0000
Message-ID: <21855.rc96141744@nixpkgs.nixlore.dev>
In-Reply-To: <21855.rc96126094@nixpkgs.nixlore.dev>
References: <21855@nixpkgs.nixlore.dev> <21855.rc96126094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21855#discussion_r96141744
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ed/default.nix b/pkgs/applications/editors/ed/default.nix
> @@ -1,21 +1,17 @@
> [...]
> -    urls = let file_md5 = "fb8ffc8d8072e13dd5799131e889bfa5"; # for fedora mirror
> -      in [
> -        ("http://pkgs.fedoraproject.org/repo/extras/ed"
> -          + "/${name}.tar.bz2/${file_md5}/${name}.tar.bz2")
> -        "http://fossies.org/linux/privat/${name}.tar.bz2"
> -      ];
> -    sha256 = "1iym2fsamxr886l3sz8lqzgf00bip5cr0aly8jp04f89kf5mvl0j";
> +    url = "http://fossies.org/linux/privat/${name}.tar.gz";

It is available, but they upgraded the hash algorithm to sha512:

```
http://pkgs.fedoraproject.org/repo/extras/ed/ed-1.14.1.tar.bz2/sha512/84396fe4e4f0bf0b591037277ff8679a08b2883207628aaa387644ad83ca5fbdaa74a581f33310e28222d2fea32a0b8ba37e579597cc7d6145df6eb956ea75db/ed-1.14.1.tar.bz2
```
