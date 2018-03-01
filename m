From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting from luks drive fails with latest kernel
Date: Thu, 01 Mar 2018 00:10:08 +0000
Message-ID: <30940.c369428428@nixpkgs.nixlore.dev>
In-Reply-To: <30940@nixpkgs.nixlore.dev>
References: <30940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30940#issuecomment-369428428
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixed it for me:

```
boot.initrd.kernelModules = [ "xts" "ecb" ];
```

([Source](https://botbot.me/freenode/nixos/2017-04-07/?msg=83616888&page=8).) Not sure if both modules are needed.
