From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh info files not linked to info directory
Date: Sat, 12 Mar 2016 14:46:04 +0000
Message-ID: <13753.c195752626@nixpkgs.nixlore.dev>
In-Reply-To: <13753@nixpkgs.nixlore.dev>
References: <13753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13753#issuecomment-195752626
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many ways to do this. If you just want to add it to your `systemPackages` you can import the unstable nixpkgs and install it from there. First clone nixpkgs repo then add the following to your config:
```
{ ... }:
let myPkgs = import $pathToNixpkgs { };
in {
  environment.systemPackages = [
    myPkgs.zsh
  ];
}
```
`$pathToNixpkgs` can either be a relative path to your nixpkgs clone or an absolute path utilizing your `NIX_PATH` environment variable. Checkout your `NIX_PATH` it should contain something like `nixpkgs=...` and `nixos-config=...`. Just add another path to it like:
```
export NIX_PATH=$NIX_PATH:mypkgs=/path/to/nixpkgs/clone
```
Now you can use `<mypkgs>` to refer to this path. For example `import <mypkgs> {};` will import the whole package tree while `import <mypkgs/lib>;` only imports the lib subdirectory. This kinda works like C includes.

Another way of doing this is via package overrides: https://nixos.org/nixpkgs/manual/#sec-modify-via-packageOverrides

If you are planning to get a bit more involved you can also let `nixpkgs` point to your fresh clone. It will then use your local nixpkg copy instead of the channel. If you still want to use stable you can simply check out the stable branch of your choice and cherry pick the changes you like.
