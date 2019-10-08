From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swipl: include GUI tools
Date: Tue, 08 Oct 2019 17:08:46 +0000
Message-ID: <70724.c539611356@nixpkgs.nixlore.dev>
In-Reply-To: <70724@nixpkgs.nixlore.dev>
References: <70724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70724#issuecomment-539611356
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding xorg to a closure can cause it to become huge. I would put in some flags on whether or not to build with xorg in mind. that way we can have a cli and gui package. Something like:

```
swiProlog
swiPrologWithGui
```
@worldofpeace  thoughts?

example package: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/default.nix
example all-packages overrides: https://github.com/NixOS/nixpkgs/blob/9acb145da327d76897fe36d26ea9cb8655c13bcc/pkgs/top-level/all-packages.nix#L9413
