From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-add doesn't work anymore
Date: Mon, 19 Nov 2018 23:02:16 +0000
Message-ID: <50455.c440073757@nixpkgs.nixlore.dev>
In-Reply-To: <50455@nixpkgs.nixlore.dev>
References: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455#issuecomment-440073757
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spend quite a while reproducing the unset `XDG_RUNTIME_DIR` in a VM, but without the success I hoped for.

Nearly every aspect of my system was recreated in that VM, but when booting up, I had a correctly set `XDG_RUNTIME_DIR` in the graphical session. So eventually I was back to an activate-and-reboot debugging cycle on my actual system.

### Problem 1: `XDG_RUNTIME_DIR` is unset by tmux

One thing had me wonder: Even when I added the variable manually, 
```nix
{ config, pkgs, ... }:{
  environment.variables = {
    EDITOR = "vim";
    XDG_RUNTIME_DIR = "/run/user/${builtins.toString config.users.users.justin.uid}";
    XDG_RUNTIIME_DIR = "/run/user/${builtins.toString config.users.users.justin.uid}";
  };
}
```
it didn't show up in my env. The same variable with a typo in it did. So it looks like, `XDG_RUNTIME_DIR` is unset by something. 


Eventually I found out, that `tmux` is responsible for this. I had
```bash
if [[ ! $TERM =~ screen ]]; then
    exec tmux
fi
```
in my `.bashrc`. When I deleted these lines, I found both `XDG_RUNTIME_DIR` and `XDG_RUNTIIME_DIR` in my env.

### Problem 2: `XDG_RUNTIME_DIR` is still not set

After banning tmux from my system, I was able to set `XDG_RUNTIME_DIR` manually, but it still is not set automatically. I fail at showing a good reproduction of this bug, so I'll probably stop working on this.
