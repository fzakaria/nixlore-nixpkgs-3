From: "scolobb" <scolobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibtex2html: init at 1.98
Date: Wed, 19 Oct 2016 19:15:46 +0000
Message-ID: <19627.c254912709@nixpkgs.nixlore.dev>
In-Reply-To: <19627@nixpkgs.nixlore.dev>
References: <19627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19627#issuecomment-254912709
X-GitHub-Login: scolobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` bash
nix-shell ~/nixpkgs -A "$pkgname" --command "export out=~/tmp/$pkgname; cd ~/tmp/$pkgname; return"
```

This what I usually do to debug my packages: run `nix-shell` for `$pkgname`, and before dropping me into interactive environment, set `out` to point to a temporary directory and `cd` into it.  The `return` at the end ensures that `nix-shell` launches an interactive shell instead of just executing the commands and exiting.

(Thanks for reviewing and merging the pull request.)
