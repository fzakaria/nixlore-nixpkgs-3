From: "paluh" <paluh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I access SELinux Python bindings?
Date: Sat, 18 Jan 2020 10:06:45 +0000
Message-ID: <70980.c575884859@nixpkgs.nixlore.dev>
In-Reply-To: <70980@nixpkgs.nixlore.dev>
References: <70980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70980#issuecomment-575884859
X-GitHub-Login: paluh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems somewhat relevant so I'm posting it here. It seems that `libselinux.py` no longer provides python2.7 `selinux` module in case for example of [`nixpart0`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/filesystems/nixpart/0.4/default.nix#L11) and its `blivet` module. Minimal example which breaks:

```nix
let
  pkgs = import ./default.nix {};
in
  pkgs.stdenv.mkDerivation {
    name = "debug-nixpart";
    NIX_PATH="nixpkgs=${pkgs.path}";
    buildInputs = [
      # pkgs.python2Packages.libselinux
      pkgs.python2Packages.nixpart0
    ];
    shellHook = ''nixpart --help'';
  }
```

It is enough to uncomment `pkgs.python2Packages.libselinux` line to get a working `nixpart`.Tested against fresh `nixpkgs/master`.
