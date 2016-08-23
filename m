From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Tue, 23 Aug 2016 18:45:49 +0000
Message-ID: <11484.c241835442@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-241835442
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed the reworked branch.

Now it generates pretty assertions, e.g.:

```
{lib, pkgs, config, ...}: with lib;
{

    boot.loader.grub.device = "/dev/sda";

    fileSystems = {
      "/" = { fsType = "tmpfs"; };
      "/foo" = { device = "/bar";
                 fsType = "none";
                 options = "bind";
               };
      "/bar" = { device = "/foo";
                 fsType = "none";
                 options = "bind";
               };
    };

}
```

produces:

```
Failed assertions:
- The ‘fileSystems’ option can't be topologically sorted: mountpoint dependency path /bar -> /foo loops to /bar
```

Also, I think it should actually speed evaluation up a bit on average,
since I fixed all the things to toposort and extract fileSystems attrset
to list only once, instead of like ten times.

Also cleaned up some copy-paste.

Evaluates ok here.

I hope I didn't break #17784, would be nice if @obadz could check that.
