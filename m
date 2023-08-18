From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terminator terminal application breaks $PATH in nix
Date: Fri, 18 Aug 2023 23:52:09 +0000
Message-ID: <47290.c1684557489@nixpkgs.nixlore.dev>
In-Reply-To: <47290@nixpkgs.nixlore.dev>
References: <47290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47290#issuecomment-1684557489
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following issue: Within (e.g.) Gnome Console, my `$PATH` looks as it should:

```
$ echo $PATH
/run/wrappers/bin:/home/haslersn/.nix-profile/bin:/etc/profiles/per-user/haslersn/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
```

However, within terminator, it's messed up with several additional paths:

```
$ echo $PATH
/nix/store/763kk6xg6vaslzh1hgvwgdk1h582b7s3-python3-3.10.12/bin:/nix/store/a9sb1di8bwajwh31kky6rf1vnc8iw77f-terminator-2.1.3/bin:/nix/store/3315pk9gmxbmyw99hbp3zdvn9vwnnhpx-cairo-1.16.0-dev/bin:/nix/store/qh8phdr7dqqdwp3iv9x9hmffg89h51nc-freetype-2.13.0-dev/bin:/nix/store/bsca0mm8zc66gnibdvp5wwpfqh5c91xa-bzip2-1.0.8-bin/bin:/nix/store/myg7z6mv1vmbbcs776iarbgxmyssy8kf-brotli-1.0.9/bin:/nix/store/idg98n1b082v1pq92rqsh4ryn0l3cz7n-libpng-apng-1.6.39-dev/bin:/nix/store/nz1h6bp2ja3mapfk7vmcamqsg0pr8gp1-fontconfig-2.14.0-bin/bin:/nix/store/is0hbqmx0yvn5x9g7w04aszc9dbm8cfx-expat-2.5.0-dev/bin:/nix/store/klz2q4ibx8dvlxklc3km7hgigm9xsd6g-glib-2.76.2-dev/bin:/nix/store/xxrq8ff9bg15lfx8k5n5y6ghycdg5dy2-gettext-0.21/bin:/nix/store/ckq57l12232l8kyhm1wrlym37bdl0bgj-glib-2.76.2-bin/bin:/run/wrappers/bin:/home/haslersn/.nix-profile/bin:/etc/profiles/per-user/haslersn/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
```

(Both tested with bash.)
