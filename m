From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Mon, 30 Oct 2017 18:29:29 +0000
Message-ID: <30399.c340540601@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-340540601
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar not that it matters much, but there is a subtle bug in that code:
```
...
  builder = nixcfg.shell;
...
```
should be
```
...
  builder = builtins.storePath nixcfg.shell;
...
```
I think the only reason it works without that is because of the `/bin/sh` Nix impurity.
