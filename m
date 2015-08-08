From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dell XPS 13 9333 touchpad doesn't work on kernel 3.18
Date: Sat, 08 Aug 2015 22:14:33 +0000
Message-ID: <9133.c129057866@nixpkgs.nixlore.dev>
In-Reply-To: <9133@nixpkgs.nixlore.dev>
References: <9133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9133#issuecomment-129057866
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In your place I'd try searching cross-distro, e.g. have you tried this?

I tried writing in /etc/nixos/configuration.nix a line

```
  boot.blacklistedKernelModules = [ "i2c-hid" ];
```

It gave me a suggested line "blacklist i2c-hid" in /etc/modprobe.d/nixos.conf, but touchpad still didn't work. I didn't check if i2c-hid was present in lsmod. When I build a new kernel, at the next reboot I will check lsmod (I have started bisecting).
