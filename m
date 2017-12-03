From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-mozc not starting (possibly libc-related)
Date: Sun, 03 Dec 2017 15:46:56 +0000
Message-ID: <32273.c348786487@nixpkgs.nixlore.dev>
In-Reply-To: <32273@nixpkgs.nixlore.dev>
References: <32273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32273#issuecomment-348786487
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly sure it is, and I've rebooted since updating. Just some things to check that it is:
```
$ echo $NIX_PATH
/home/james:nixos-config=/etc/nixos/configuration.nix:nixpkgs=/home/james/nixpkgs
$ sudo nixos-rebuild build -k 
[sudo] password for james: 
building Nix...
building the system configuration...
$ nix-env -iA g.everything
replacing old ‘everything’
installing ‘everything’
downloading ‘https://static.rust-lang.org/dist/channel-rust-stable.toml’... [0/0 KiB, 0.0 KiB/s]
building path(s) ‘/nix/store/m4i6knvzxhjfnwk45j0g865j6w0l92rw-user-environment’
created 8 symlinks in user environment
$ ls -l ~/.nix-defexpr/g
lrwxrwxrwx 1 james nogroup 19 Dec 14  2016 /home/james/.nix-defexpr/g -> /home/james/nixpkgs
```
Plus OP's technical details.
