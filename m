From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Wed, 02 Sep 2015 14:48:21 +0000
Message-ID: <287.c137109756@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-137109756
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried building `texlive.combined.scheme-small` on your branch; it failed with invalid md5 sum for `xetex` [1](https://github.com/abbradar/nixpkgs/commit/c0847c8e5d515b97cc65c30024eab5cc00ab0e8b) and then failed with this:

```
building path(s) ‘/nix/store/vas0mlfzh32la859qab8qls0132j49d3-texlive-combined-2015’
created 479 symlinks in user environment
cp: cannot stat '/nix/store/vas0mlfzh32la859qab8qls0132j49d3-texlive-combined-2015/share/texmf/scripts/texlive/fmtutil.pl': No such file or directory
builder for ‘/nix/store/n8pg0wnsfj6ysjk80p1mblywrypfbvi5-texlive-combined-2015.drv’ failed with exit code 1
```

I guess it should have been in `tetex` but I don't know much about structure of LaTeX packages...
