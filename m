From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slim: can't easily benefit from `services.xserver.startGnuPGAgent`
Date: Sun, 28 Jun 2015 09:06:04 +0000
Message-ID: <8538.c116230988@nixpkgs.nixlore.dev>
In-Reply-To: <8538@nixpkgs.nixlore.dev>
References: <8538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8538#issuecomment-116230988
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default `slim.conf` (the one shipped with the source) has:

```
login_cmd           exec /bin/bash -login ~/.xinitrc %session
```

Unfortunately it is a little more complicated on NixOS. The slim module uses `login_cmd` to execute `${dmcfg.session.script}`, which is defined in `display-managers/default.nix` via some crazy [`apply` magic](https://github.com/NixOS/nixpkgs/blob/3ff2dfb7fa9c9ad8c06eac6199aa8443fbd6f003/nixos/modules/services/x11/display-managers/default.nix#L271). So it ends up executing the `xsession` script [defined above](https://github.com/NixOS/nixpkgs/blob/3ff2dfb7fa9c9ad8c06eac6199aa8443fbd6f003/nixos/modules/services/x11/display-managers/default.nix#L38) and… um… I don’t really see any way to configure that right now :disappointed:.

But what I do see is that the script sources `/etc/profile` but not `~/.profile` _and_ it also sources `~/.xprofile`. So, even though I’m not a great fan of how all this stuff works right now, seems that this can be easily fixed.

First of all, you can already use `~/.xprofile`. Second, sourcing `$HOME/.profile` can be easily added next to `. /etc/profile`.
