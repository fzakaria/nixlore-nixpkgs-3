From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.trivial: add a new importJSON function
Date: Sat, 09 Apr 2016 12:26:31 +0000
Message-ID: <13552.c207782774@nixpkgs.nixlore.dev>
In-Reply-To: <13552@nixpkgs.nixlore.dev>
References: <13552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13552#issuecomment-207782774
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also thought about a composeN function that takes a list of functions and composes them all from right to left (since without operator it quickly degrades to (compose (compose (compose …)))

~~Oh, I've been blind! You can nicely avoid nesting parentheses even with this binary `compose`:~~

``` nix
compose f1 compose f2 compose f3 f4 == f1 . f2 . f3 . f4 # NOT true
```

~~You can even easily append the final application.~~
