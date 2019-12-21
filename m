From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Sat, 21 Dec 2019 17:58:20 +0000
Message-ID: <75247.c568199839@nixpkgs.nixlore.dev>
In-Reply-To: <75247@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#issuecomment-568199839
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Elyhaka thanks, I totally missed that regression :o I verified that the wrapper was adding arguments but didn't realise that some where missing. I've had a look at `pkgs/build-support/setup-hooks/wrap-gapps-hook.sh` and noticed that `wrapGAppsHook` must be executed to initialize the variables. It should work as expected now. I've also updated `buildInputs` as it turns out that only `gdk-pixbuf` should be required.

The reason for the `dontWrapGApps=true` hack is that I would like to avoid wrapping all binaries and wrapping sway twice:
```
[root@nixos-unstable:/var/nixpkgs]# ls -al /nix/store/k4cm6pvbc37iwz9ac6vb38kvzpwipczc-sway-1.2/bin/
total 44
dr-xr-xr-x 2 root root 4096 Jan  1  1970 .
dr-xr-xr-x 5 root root 4096 Jan  1  1970 ..
-r-xr-xr-x 1 root root 1047 Jan  1  1970 sway
-r-xr-xr-x 1 root root  959 Jan  1  1970 swaybar
lrwxrwxrwx 1 root root   74 Jan  1  1970 .swaybar-wrapped -> /nix/store/86gzfk3pj8bg4clw2var203id2br8wr2-sway-unwrapped-1.2/bin/swaybar
-r-xr-xr-x 1 root root  959 Jan  1  1970 swaymsg
lrwxrwxrwx 1 root root   74 Jan  1  1970 .swaymsg-wrapped -> /nix/store/86gzfk3pj8bg4clw2var203id2br8wr2-sway-unwrapped-1.2/bin/swaymsg
-r-xr-xr-x 1 root root  959 Jan  1  1970 swaynag
lrwxrwxrwx 1 root root   74 Jan  1  1970 .swaynag-wrapped -> /nix/store/86gzfk3pj8bg4clw2var203id2br8wr2-sway-unwrapped-1.2/bin/swaynag
lrwxrwxrwx 1 root root   71 Jan  1  1970 .sway-wrapped -> /nix/store/86gzfk3pj8bg4clw2var203id2br8wr2-sway-unwrapped-1.2/bin/sway
-r-xr-xr-x 1 root root  956 Jan  1  1970 .sway-wrapped_
```

With this hack only sway will be wrapped and also only once (if I think about it it should also be possible to get rid of `.sway-wrapped` by using something like `makeWrapper $oldBinary $wrapper $args` but that could be optimized later):
```
[root@nixos-unstable:/var/nixpkgs]# ls -al /nix/store/0g4gkad9ikim9hf94sgzn9g3dgnganbv-sway-1.2/bin/
total 28
dr-xr-xr-x 2 root root 4096 Jan  1  1970 .
dr-xr-xr-x 5 root root 4096 Jan  1  1970 ..
-r-xr-xr-x 1 root root 1046 Jan  1  1970 sway
lrwxrwxrwx 1 root root   74 Jan  1  1970 swaybar -> /nix/store/86gzfk3pj8bg4clw2var203id2br8wr2-sway-unwrapped-1.2/bin/swaybar
lrwxrwxrwx 1 root root   74 Jan  1  1970 swaymsg -> /nix/store/86gzfk3pj8bg4clw2var203id2br8wr2-sway-unwrapped-1.2/bin/swaymsg
lrwxrwxrwx 1 root root   74 Jan  1  1970 swaynag -> /nix/store/86gzfk3pj8bg4clw2var203id2br8wr2-sway-unwrapped-1.2/bin/swaynag
lrwxrwxrwx 1 root root   71 Jan  1  1970 .sway-wrapped -> /nix/store/86gzfk3pj8bg4clw2var203id2br8wr2-sway-unwrapped-1.2/bin/sway
```

**Edit:**
> @primeos : It works with the last commit +1

Awesome, thanks :)
