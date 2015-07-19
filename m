From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: respect the `name` argument
Date: Sun, 19 Jul 2015 12:10:52 +0000
Message-ID: <8795.c122653139@nixpkgs.nixlore.dev>
In-Reply-To: <8795@nixpkgs.nixlore.dev>
References: <8795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8795#issuecomment-122653139
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to break when `name` is used. For example (with this PR applied):

```
$ nix-build -A attic.src
error: invalid file name ‘attic-0.16-src’
(use ‘--show-trace’ to show detailed location information)
```
