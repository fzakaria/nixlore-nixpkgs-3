From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: use leaveDotGit as input for the hash, i.e. rebuild if it changes
Date: Sat, 07 Mar 2015 19:50:13 +0000
Message-ID: <6700.c77706626@nixpkgs.nixlore.dev>
In-Reply-To: <6700@nixpkgs.nixlore.dev>
References: <6700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6700#issuecomment-77706626
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine for me

``` bash
$ nix-prefetch-git --url  https://github.com/kien/ctrlp.vim
Initialized empty Git repository in /tmp/git-checkout-tmp-cQbXx1px/git-export/.git/
.....
path is /nix/store/v08x4g7mdwxvqf7xy8p6kjw1mfw825x4-git-export
...
$ nix-prefetch-git --leave-dotGit --url  https://github.com/kien/ctrlp.vim
Initialized empty Git repository in /tmp/git-checkout-tmp-9fGInkgp/git-export/.git/
.....
path is /nix/store/8kcrqy9mcpvc4h1jzmar42rmvwcr2dpb-git-export
```
