From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add findFirstIndex
Date: Tue, 28 Jun 2016 22:49:43 +0000
Message-ID: <16559.c229207711@nixpkgs.nixlore.dev>
In-Reply-To: <16559@nixpkgs.nixlore.dev>
References: <16559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16559#issuecomment-229207711
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you can achieve what you want using this builtin:

```
nix-repl> builtins.parseDrvName "3.4.5-3"
{ name = "3.4.5"; version = "3"; }
```

`stringsToCharacter` is very inefficient so we are trying to avoid it. It seems like other packages depending on qtbase are also doing the same sort of things so it might make sense to export that mainVersion in the qtbase passtrough instead.
