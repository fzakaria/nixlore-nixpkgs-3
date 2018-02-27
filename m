From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Tue, 27 Feb 2018 16:18:45 +0000
Message-ID: <24717.c368934525@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-368934525
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My hero.

```console
$ nix-env -f . -iA tmux
replacing old 'tmux-2.6-allexe'
installing 'tmux-2.6'
these paths will be fetched (0.03 MiB download, 0.03 MiB unpacked):
  /nix/store/wg7vqkbjmq1ivsxisc339dpjr848zn85-tmux-2.6-man
copying path '/nix/store/wg7vqkbjmq1ivsxisc339dpjr848zn85-tmux-2.6-man' from 'https://cache.nixos.org'...
building '/nix/store/5vil3pancacr9hp7g8302dchgihy62d0-user-environment.drv'...
created 3667 symlinks in user environment
```

Unfortunately it never makes it into my profile?
The high-level result is that `man tmux` doesn't work, but `ls ~/.nix-profile/share/man/man1` doesn't contain `tmux` either.   Is this expected? (sorry I haven't looked deeply at the PR or the underlying implementation details yet)
