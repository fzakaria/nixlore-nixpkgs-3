From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Sat, 18 May 2019 06:18:17 +0000
Message-ID: <287.c493652188@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-493652188
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'm struggling to figure out how to get [`url.sty`](https://ctan.org/pkg/url) installed.  Or how to use CTAN with Nix.  This issue is the closest thing I've found.  Would a kind soul give me a clue on a tip?

Generally the thing you put into a package list looks like:
```
pkgs.texlive.combine {
  inherit (pkgs.texlive) scheme-small url;
}
```

This expression is a TeXLive package with `url` included.
