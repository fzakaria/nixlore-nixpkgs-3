From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy390 Needed
Date: Sun, 02 Dec 2018 12:54:42 +0000
Message-ID: <49679.c443505406@nixpkgs.nixlore.dev>
In-Reply-To: <49679@nixpkgs.nixlore.dev>
References: <49679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49679#issuecomment-443505406
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can build packages from the repository by using the `-I` parameter:

```
$ cd nixpkgs
$ nix-build -I nixpkgs=$(realpath .) -A linuxPackages.nvidia_x11_legacy304
$ sudo nixos-rebuild switch -I nixpkgs=$(realpath .)
```

For more ad-hoc questions, you can also join IRC.
