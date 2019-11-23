From: "sylv-io" <sylv-io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libinput: apply options to all device types
Date: Sat, 23 Nov 2019 09:43:14 +0000
Message-ID: <72774.c557783018@nixpkgs.nixlore.dev>
In-Reply-To: <72774@nixpkgs.nixlore.dev>
References: <72774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72774#issuecomment-557783018
X-GitHub-Login: sylv-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks touchpads by stopping the libinput driver from being associated with them. cc @7c6f434c

[40-libinput.conf](https://github.com/whot/xf86-input-libinput/blob/master/conf/40-libinput.conf), does this already.
e.g.:
```
[    26.242] (**) Synaptics TM3276-031: Applying InputClass "evdev touchpad catchall"
[    26.242] (**) Synaptics TM3276-031: Applying InputClass "libinput touchpad catchall"
[    26.242] (**) Synaptics TM3276-031: Applying InputClass "libinputConfiguration"
```
`libinput touchpad catchall` overrides the driver definition of evdev and `libinputConfiguration` does apply because it matches the driver.
Therefore it also applies to other input devices, which uses libinput.
