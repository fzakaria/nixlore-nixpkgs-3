From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkFarmFromDrvs: Add a trivial builder to create a linkFarm from a list of derivations
Date: Tue, 28 Jan 2020 01:19:37 +0000
Message-ID: <70154.c579034694@nixpkgs.nixlore.dev>
In-Reply-To: <70154@nixpkgs.nixlore.dev>
References: <70154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70154#issuecomment-579034694
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch `linkFarmFromDrvs` (and the similar `linkFarm` function), just create a bunch of symlinks in a directory:
```console
$ nix-build -E 'with import ./. {}; linkFarmFromDrvs "example" [ pkgs.hello pkgs.gcc pkgs.xterm ]'
...
/nix/store/hsi98apxc80l8r3lpi13hzc3lk8i8623-example
$ tree /nix/store/hsi98apxc80l8r3lpi13hzc3lk8i8623-example
/nix/store/hsi98apxc80l8r3lpi13hzc3lk8i8623-example
├── gcc-wrapper-8.3.0 -> /nix/store/7hzmz83nv8khpwsk858yaac7y3idh0a7-gcc-wrapper-8.3.0
├── hello-2.10 -> /nix/store/rr3y0c6zyk7kjjl8y19s4lsrhn4aiq1z-hello-2.10
└── xterm-348 -> /nix/store/y0cz7w39v4sb743mix5qps3kc2ra9b72-xterm-348
```
You can see that the directory `/nix/store/hsi98apxc80l8r3lpi13hzc3lk8i8623-example` just contains a bunch of symlinks to other derivations.

However, `symlinkJoin` actually replicates the directory structure from the original derivations:
```console
$ nix-build -E 'with import <nixpkgs> {}; symlinkJoin { name = "example"; paths = [ pkgs.hello pkgs.stack ]; }'
/nix/store/wh0nkyg2qklrlq74z17fpy6yqfbdxc4m-example
$ tree /nix/store/wh0nkyg2qklrlq74z17fpy6yqfbdxc4m-example
/nix/store/wh0nkyg2qklrlq74z17fpy6yqfbdxc4m-example
├── bin
│   ├── hello -> /nix/store/qy93dp4a3rqyn2mz63fbxjg228hffwyw-hello-2.10/bin/hello
│   └── stack -> /nix/store/6lzdpxshx78281vy056lbk553ijsdr44-stack-2.1.3.1/bin/stack
└── share
    ├── bash-completion
    │   └── completions
    │       └── stack -> /nix/store/6lzdpxshx78281vy056lbk553ijsdr44-stack-2.1.3.1/share/bash-completion/completions/stack
    ├── fish
    │   └── vendor_completions.d
    │       └── stack.fish -> /nix/store/6lzdpxshx78281vy056lbk553ijsdr44-stack-2.1.3.1/share/fish/vendor_completions.d/stack.fish
    ├── info
    │   └── hello.info -> /nix/store/qy93dp4a3rqyn2mz63fbxjg228hffwyw-hello-2.10/share/info/hello.info
...
```
You can see here that `symlinkJoin` tries to replicate the directory structure from the input derivations, while `linkFarmFromDrvs` just creates a link directory with symlinks.

------------------------------------------

We use `linkFarmFromDrvs` a bunch of places in our code base at work.  Normally in CI when we want to test that a bunch of loosely-related derivations (normally tests) are able to be built, but we rarely access the actual output of the derivations.
