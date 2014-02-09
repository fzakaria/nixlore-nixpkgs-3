From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing gnome-terminal fails; could not find gtk-builder-convert
Date: Sun, 09 Feb 2014 15:03:00 +0000
Message-ID: <1718.c34576058@nixpkgs.nixlore.dev>
In-Reply-To: <1718@nixpkgs.nixlore.dev>
References: <1718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1718#issuecomment-34576058
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this. I'm on the binary channel, from yesterday (git commit b95b70c7a6a21f4ec2d4d2dd684b59404c950527):

```
$ nix-env -qaP | grep -i "gnome.*terminal"
nixos.pkgs.gnome3.gnome_terminal            gnome-terminal-3.10.2

$ nix-env -i gnome-terminal
installing `gnome-terminal-3.10.2'
building path(s) `/nix/store/7a2xyq01dkm1yr1p96sn931yq8flp2d4-user-environment'
created 2491 symlinks in user environment

$ cd nixpkgs
$ nix-build -A gnome3.gnome_terminal
/nix/store/s0074r7ky0clx1cvi8g5969kfk26bl0y-gnome-terminal-3.10.2
```

Hm, how did you get gnome-terminal-3.4 and not 3.10 like I did?

Try updating or download a newer ISO?
