From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Sun, 29 Apr 2018 21:59:50 +0000
Message-ID: <30399.c385285255@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-385285255
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone coming late to this discussion and just wondering what the simplest way to achieve this with nix2 is, all you need to do is put these couple lines at the top of your nix file (no other files, overlays, `NIX_PATH`, or other dependencies required).

```
$ cat demo.nix
with import (builtins.fetchTarball {
  url = "https://github.com/nixos/nixpkgs/archive/91e58ad48ae5f6d64d3989f7ca133fe90a9b20cc.tar.gz";
  sha256 = "12nxpqxwxip13ydawk7awabimdj56g8dy984lbl8ip916qvkd9y0";
}) {};

# Rest of the nix expression as normal, for example:
{
  demo = buildEnv {
    name = "demo";
    paths = [ emacs tmux ripgrep ];
  };
}
```
which will now work with `nix build -f demo.nix`, no `NIX_PATH` or channels required.
