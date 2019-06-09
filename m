From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinning nixpkgs in configuration.nix?
Date: Sun, 09 Jun 2019 09:34:47 +0000
Message-ID: <62832.c500198852@nixpkgs.nixlore.dev>
In-Reply-To: <62832@nixpkgs.nixlore.dev>
References: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-500198852
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * do I need to specify `-I nixos-config=...`?

Only if you set `nix.nixPath`. Otherwise it defaults to `/etc/nixos/configuration.nix`. I would do it though, so that you can checkout the repo anywhere you want.

> * do I need to specify `nix.nixPath` in `configuration.nix`?

You might want that if you want other Nix commands to use that pinned repo. Probably something like the following might work.
```nix
nix.nixPath = [ "nixpkgs=${<nixpkgs>}" ];
```
> * is that `-I nixpkgs=...` in `nixos-rebuild` sufficient for setting the nixpkgs for all subsequent calls to `nix-shell`, `nixos-rebuild` etc or do I need to set `nix.nixPath` or something else for that?

No, `-I` flags only apply to the command they are passed to. They do not even apply recursively (e.g. if you run `nix-build` in `nix-shell` with `-I` you will want to pass it to `nix-build` as well). So setting `nix.nixPath` is probably desirable, see the previous point.

> How about this: Could I pin nixpkgs with `nix-channel` somehow? Some very sloppy pseudo sketching:
>
> ```
> nix-channel --add mynixpkgs.nix nixos
> ```
>
> And mynixpkgs.nix would be something like:
>
> ```
> builtins.fetchTarball {....}
> ```
>
> Then, changing nixpkgs commit would require modiyfying mynixpkgs.nix, calling nix-channel and then I can run any nixos-rebuild or nix-shell or anything consistently. Does this make sense?

You could use `nix-channel --add https://github.com/NixOS/nixpkgs/archive/hash-of-the-commit-to-pin.tar.gz nixos` but Nix would not know the URI is immutable and would try to re-download it every once in a while. Also there would not be an hash check.

Your solution might work but I am not familiar enough with `nix-channel` to says so conclusively. You would need to try it or read the source code to know for sure.
