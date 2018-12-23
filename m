From: "zfnmxt" <zfnmxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Sun, 23 Dec 2018 00:09:13 +0000
Message-ID: <24711.c449605347@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-449605347
X-GitHub-Login: zfnmxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wedens Could you post your `configuration.nix`? I can't seem to get bumblebee working, nor the dynamic prime switching. (I did get the static prime to work, i.e. only the Nvidia card is used. Really need the switching, though.)

Nevermind: I was able to at least boot with Intel by specifying the BusID for the Intel GPU in `xorg.conf`. (You can do this using the `services.xserver.deviceSection` option.). I get the exact same `failed to set DRM` error with `optirun`, however. :(
