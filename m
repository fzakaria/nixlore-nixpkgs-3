From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider changing `nixpkgs-overlays` to a list of paths
Date: Sun, 02 Jul 2017 21:20:40 +0000
Message-ID: <27065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27065
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I recently started investigating what would be the most convenient way for an inexperienced nix user to be able to use `nix` to install software from a privately managed set of expressions, which I would maintain for our team.
Turns out that pointing `nixpkgs-overlays` in your `$NIX_PATH` to a git-repository tarball is a real nice way to do that:
`"nixpkgs-overlays=https://github.com/knedlsepp/nixpkgs-overlays/archive/master.tar.gz"`.
This has the benefits of not manually having to go to `~/.config/nixpkgs/overlays` and `git pull`ing in eventual changes. It has basically the same semantics as subscribing to a channel.
To be able to take this to the next level however I would really love to be able to specify a list of overlays instead of a single path.
Since we want overlays to be stackable it seems like a no-brainer to want something like:
```
NIX_PATH="nixpkgs=['http://nixos.org/channels/nixos-17.03/nixexprs.tar.xz', 'http://www.github.com/overlay1/master.tar.gz', 'http://www.github.com/overlay2/master.tar.gz']:nixpkgs-16-09=[...]"
```
I'm not sure what would be the best syntax for that, since this might not be as easily achievable with the current colon notation, but this would certainly be a nice and tidy way to have a custom package set without the hassle of manually managing some `~/.config` directory.

Maybe something along the following lines would be doable
```
NIX_PATH="nixpkgs='<pkgs>':'<overlay1>':'<overlay2>':nixpkgs-16-09='<pkgs-16-09>':'<overlay3>':'<overlay4>'"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27065
