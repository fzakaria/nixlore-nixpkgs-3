From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee not working with Steam?
Date: Wed, 13 Dec 2017 04:22:46 +0000
Message-ID: <32550.c351278281@nixpkgs.nixlore.dev>
In-Reply-To: <32550@nixpkgs.nixlore.dev>
References: <32550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32550#issuecomment-351278281
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I took a look at the source and played around a bit, and I can see now that `withPrimus` serves to put `primusrun` into the FHS environment and that's about it. I also see one can pass an `extraPkgs` function to add other packages into the FHS environment as well. 

I've used the following in my `configuration.nix` (I have an overlay, but it's shared between hosts and my multimedia PC runs Steam on NixOS but of course has nothing to do with Optimus):

```
  nixpkgs.config.packageOverrides = superPkgs: {
    steam = superPkgs.steam.override {
      withPrimus = true;
      extraPkgs = p: with p; [
        glxinfo        # for diagnostics
        nettools       # for `hostname`, which some scripts expect
        bumblebee      # for optirun
      ];
    };
  };
```

It's now clear that `primusrun` and `optirun` can work perfectly well inside the Steam chroot, provided that they are there. But neither of them wraps the FHSUserEnv properly. I think this would be really good to add to whatever Bumblebee documentation we have.

Here are the examples of what I mean in the paragraph above. First, with `optirun`:

```
$ optirun steam-run glxinfo |grep vendor
server glx vendor string: SGI
client glx vendor string: Mesa Project and SGI
OpenGL vendor string: Intel Open Source Technology Center
$ steam-run optirun glxinfo |grep vendor
server glx vendor string: VirtualGL
client glx vendor string: VirtualGL
OpenGL vendor string: NVIDIA Corporation
```

and for `primusrun`:
```
$ primusrun steam-run glxinfo |grep vendor
server glx vendor string: SGI
client glx vendor string: Mesa Project and SGI
OpenGL vendor string: Intel Open Source Technology Center
$ steam-run primusrun glxinfo |grep vendor
server glx vendor string: NVIDIA Corporation
client glx vendor string: primus
OpenGL vendor string: NVIDIA Corporation

```

I think it would be good to add some documentation on this, either to the Steam section of the Nixpkgs documentation, or maybe some Bumblebee documentation for NixOS.

Thanks for pointing me in the right direction, @srhb!
