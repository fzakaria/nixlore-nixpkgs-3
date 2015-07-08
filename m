From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Powertop doesn't work out of the box
Date: Wed, 08 Jul 2015 01:46:50 +0000
Message-ID: <5424.c119396483@nixpkgs.nixlore.dev>
In-Reply-To: <5424@nixpkgs.nixlore.dev>
References: <5424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5424#issuecomment-119396483
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run `sudo powertop`, I get this broken output:

```
  unknown op '{'
                Model-specific registers (MSR)           not found (try enabling CONFIG_X86_MSR).
                         read_msr cpu0 0xe8 : No such file or directory
```

And then it's back to the bash prompt but my terminal is all weird and scrolling just activates up and down key presses, like it does in `screen`.

nixos-version: 15.06pre64423.4e5e441 (Dingo)

[/etc/nixos/configuration.nix](https://github.com/andrewrk/dotfiles/blob/2388ce609d5b3d2a85fa18c2a3b9c4e664a678a5/nixconfigs/configuration.nix) (add powertop to the packages installed)

`sudo modprobe msr` fixed it. I wonder, what would be the best way to make this a good experience for NixOS users without them having to troubleshoot and stumble upon this issue?
