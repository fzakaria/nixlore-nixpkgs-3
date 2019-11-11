From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Mon, 11 Nov 2019 11:34:03 +0000
Message-ID: <63720.c552407753@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-552407753
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My main issue being that it always boots as if it was a fresh sd-card install (nixos-rebuild switch after that and back on my feet to my latest generation). I guess it's because the boot files are not updating during the generation switch (I am not sure whether i am at fault or not here).

It's indeed not updated when switching generation (in my current setup at least).
For now, i overcome my issue by manually editing `/boot/firmware/cmdline.txt` to target my latest generation (as per referenced in the `/boot/extlinux/extlinux.conf` entries). 

--- 
More details for those interested:

```
root@rpi4> cat /boot/firmware/cmdline-original.txt
loglevel=7 init=/nix/store/7zqncsqnaq2d0y2kiwzwsrvqxx5f2m49-nixos-system-nixos-19.09.git.cc5baf2/init  # this matches the 'first' generation in /boot/extlinux/extlinux.conf
root@rpi4> cat /boot/firmware/cmdline.txt                                                                                                                                                                                                    
loglevel=7 init=/nix/store/9bvpahky50f33xp4wmny6q5rw0grgvia-nixos-system-rpi4-19.09.git.cc5baf2/init  # last generation
```

Note: 
`cmdline.txt` is the default file looked up by the current bootloader when nothing is specified in `/boot/config/config.txt`
