From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS cross-compile support
Date: Mon, 17 Nov 2014 18:41:44 +0000
Message-ID: <4963.c63352815@nixpkgs.nixlore.dev>
In-Reply-To: <4963@nixpkgs.nixlore.dev>
References: <4963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4963#issuecomment-63352815
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'm interested in this; it has been a goal of mine since I started using NixOS. I think nixpkgs/NixOS can be (vastly) better than Buildroot/Yocto/Poky/T2/PTXdist/... I'm subscribed to the Buildroot mailing list and see them facing many of the issues that nix has already solved (build reproducability, build host isolation). Quite frustrating!

I've read https://nixos.org/wiki/CrossCompiling, and tried to understand what exactly @viric has been doing to cross-compile for the RaspberryPi etc. The wiki describes just cross-compiling single packages; it doesn't describe cross-compiling a whole NixOS system. So I'm still uncertain how @viric gets from building "bison" for a target, to getting something that can be used. (Btw, building the bootstrap tools for raspberryPi is broken in git master.)

I made an attempt to inject cross-compilation into nixos-rebuild like this:

```
  # configuration.nix snippet
  nixpkgs.config = {
    packageOverrides = pkgs: import ../cross-arm.nix;
  };
```

That doesn't work for at least one reason; when enabling cross-compilation, derivations get two extra attributes: `.nativeDrv` and `.crossDrv`. But the standard derivation attribute is still the "native" one.

I think it should be changed:
- Derivations should not have `.nativeDrv` and `.crossDrv` attributes that show up only when cross compiling.
- Derivations should always have a `.hostDrv` attribute, that is the derivation built for the build host.
- Derivation attributes should default to the "target" variant. When not cross-compiling target == host.

About cross-compiling a full NixOS system:
I personally think that cross-compiling a full GNU/Linux distro is a lot of pain. My idea has been to cross-compile a minimal NixOS system, and then build anything beyond that "natively" in VMs. Well, it's not really my idea, I've adopted it from Rob Landley. I recommend to read his http://landley.net/aboriginal/downloads/presentation.pdf (warning: 36 MiB PDF).

@viric: Do you have some thoughts about this?
