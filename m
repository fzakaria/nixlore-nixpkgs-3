From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-env -i emacs" installs "emacs-2048-game-20151026.1433"
Date: Thu, 18 Feb 2016 10:18:19 +0000
Message-ID: <12353.c185640250@nixpkgs.nixlore.dev>
In-Reply-To: <12353@nixpkgs.nixlore.dev>
References: <12353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12353#issuecomment-185640250
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat that is totally bizarre. I'm on a 7 day old commit:
```
$ cat $(nix-instantiate --find-file 'nixpkgs/.git-revision')
9a7b24ad04171f97521b422aef6668539341ecd0
$ nix-env -e emacs
uninstalling ‘emacs-24.5’
building path(s) ‘/nix/store/a98ricnkxfy3dps8mc7k4vgm7gbbx4kh-user-environment’
created 2691 symlinks in user environment
$ nix-env -i -f '<nixpkgs>' -A emacs
installing ‘emacs-24.5’
$ nix-env -u emacs
upgrading ‘emacs-24.5’ to ‘emacs-2048-game-20151026.1433’
building path(s) ‘/nix/store/b5l07m6hd1p3wv5msafafy81zazxwxn2-user-environment’
created 2694 symlinks in user environment
```
