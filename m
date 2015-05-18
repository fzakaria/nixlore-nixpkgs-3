From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Add services file for taskwarrior server service
Date: Mon, 18 May 2015 22:01:28 +0000
Message-ID: <7771.c103226911@nixpkgs.nixlore.dev>
In-Reply-To: <7771@nixpkgs.nixlore.dev>
References: <7771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7771#issuecomment-103226911
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the current state? How can we help you?

I see two thing we need to do:
- add taskwarrior to `nixos/modules/module-list.nix`
- changelog in `nixos/doc/manual/release-notes/rl-unstable.xml`
- (optional) write a test for the service

Btw you can find syntax errors very easy with nix-instantiate:

```
nix-instantiate --eval-only --strict --xml nixos/modules/services/misc/taskserver.nix
```
