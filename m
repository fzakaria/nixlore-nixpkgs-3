From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee with legacy nvidia driver
Date: Wed, 24 Feb 2021 15:51:47 +0000
Message-ID: <30185.c785173729@nixpkgs.nixlore.dev>
In-Reply-To: <30185@nixpkgs.nixlore.dev>
References: <30185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30185#issuecomment-785173729
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But only under `root` or `sudo`. But this seems to be [a different unsolved problem](https://github.com/NixOS/nixpkgs/issues/20009).

This could be fixed by adding user to `video` group tho I'm still getting

```
[ 3730.221820] [ERROR]Cannot access secondary GPU - error: [XORG] (EE) /dev/dri/card0: failed to set DRM interface version 1.4: Permission denied
```

but the error seems to be coming from socket. 

I'm trying this on 20.09 on laptop which can only do legacy driver, no luck so far. Only managed to get `prime.sync` mode running but offload doesn't seem to be supported with legacy driver.
