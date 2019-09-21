From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 0.33 -> 1.1
Date: Sat, 21 Sep 2019 03:29:38 +0000
Message-ID: <69182.c533763634@nixpkgs.nixlore.dev>
In-Reply-To: <69182@nixpkgs.nixlore.dev>
References: <69182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69182#issuecomment-533763634
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm seeing upstream uses the meson build system, can you port to using this?
> 
> I know for sure we'll need to disable the tests.
> 
> ```
> mesonFlags = [
>   "-Dtests=false"
> ];
> ```

Sure! I also noticed this and am excited to see it, I just didn't know that it would be preferable to switch already, since it's still new. I'll do this now.

> 
> Can you also add the udev rules to the wacom module?
> I believe it should be as simple as adding this package at
> 
> https://github.com/NixOS/nixpkgs/blob/d8adf06d355e9f49c86089c7231202094f4ede05/nixos/modules/services/x11/hardware/wacom.nix#L41

I was thinking about doing this kind of thing in a followup PR. As for why I don't just add it there, I have some reservations: This is an X11 specific file, but these udev rules are just as important if you are using Wayland. Would it make sense to perhaps have a `config.hardware.wacom` config option instead that includes the udev rules? Not sure exactly how it should be structured in relation to `config.services.xserver.wacom`.
