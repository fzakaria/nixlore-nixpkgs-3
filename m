From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Mon, 07 Dec 2015 11:20:33 +0000
Message-ID: <11484.c162490197@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-162490197
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't. My primary use case is mount binding simple sequences in initrd
(complicated netboot).

It's not actually a cycle. Notice that your example also can't be expressed with fileSystems:

```
fileSystems = {
  "/" = { fsType = "tmpfs"; };
  "/foo" = { device = "/dev/some";
             fsType = "xfs"; };
  "/bar" = { device = "/foo/image";
             fsType = "xfs"; };
  "/foo" = { device = "/bar";
             fstype = "none";
             options = "bind";
           };
};
```

repeats "/foo".

I can, however, imagine a way to implement this by a kind of explicit
"version" field in `fileSystems.*` submodule, or, more NixOS-sy,
describing actual mountpoint explicitly and making newer "/foo" receive
higher "version" than old "/foo", e.g.:

```
fileSystems = {
  "/" = { fsType = "tmpfs"; };
  "/foo-v1" = { mountpoint = "/foo";
                device = "/dev/some";
                fsType = "xfs"; };
  "/bar"    = { device = "/foo/image";
                fsType = "xfs"; };
  "/foo-v2" = { mountpoint = "/foo";
                needs  = [ "/foo-v1" ];
                device = "/bar";
                fstype = "none";
                options = "bind";
              };
};
```

What you've reminded me is that I didn't think about other types of
cycles which might hang `nix-instantiate` with current implementation. I
need to check this.
