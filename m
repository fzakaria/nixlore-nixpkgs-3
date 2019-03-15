From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/manual: clarify declarative packages section
Date: Fri, 15 Mar 2019 00:43:22 +0000
Message-ID: <57617.c473117935@nixpkgs.nixlore.dev>
In-Reply-To: <57617@nixpkgs.nixlore.dev>
References: <57617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57617#issuecomment-473117935
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, what about this instead? After this code example:
```
$ nix-env -qaP '*' --description
nixos.firefox   firefox-23.0   Mozilla Firefox - the browser, reloaded
...
```
place

> Note: the `nixos` prefix tells us that we want to get the package from the `nixos` channel and works only in CLI tools. In declarative configuration use `pkgs` prefix (variable).

A note about `pkgs` being a variable is fine, but it isn't root channel. It is root's `nixos` channel. Not sure how to communicate this better.
