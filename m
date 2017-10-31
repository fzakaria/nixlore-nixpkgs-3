From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEMU has no option to be compiled w/ GTK support
Date: Tue, 31 Oct 2017 11:10:47 +0000
Message-ID: <30889.c340730983@nixpkgs.nixlore.dev>
In-Reply-To: <30889@nixpkgs.nixlore.dev>
References: <30889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30889#issuecomment-340730983
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill, thanks!

But are you sure `qemu -display gtk …` worked without adding `--enable-gtk` to `configureFlags`?

I tried to do this in a `vm-configuration.nix` like that:

```nix
{
  system.build.qemu = with pkgs;
    lib.overrideDerivation qemu_test (oldAttrs: {
      buildInputs = oldAttrs.buildInputs ++ [ gtk3 ];
    });
}
```

and it rebuilt correctly, but **no GTK support**.

If you do this instead:

```nix
{
  system.build.qemu = with pkgs;
    lib.overrideDerivation qemu_test (oldAttrs: {
      buildInputs = oldAttrs.buildInputs ++ [ gtk3 ];
      configureFlags = oldAttrs.configureFlags ++ [ "--enable-gtk" ];
    });
}
```

… then `./configure` fails:

```
configure flags: --prefix=/nix/store/p184f2765l7y69i0kyzm99jsahiwks0r-qemu-x86-only-for-vm-tests-2.8.1.1 --smbd=smbd --audio-drv-list=alsa,pa,sdl, --sysconfdir=/etc --localstatedir=/var --enable-numa --enable-seccomp --enable-spice --target-list=i386-softmmu,x86_64-softmmu --enable-linux-aio --enable-gtk 

ERROR: User requested feature gtk
       configure was not able to find it.
       Install gtk2 or gtk3 devel

builder for ‘/nix/store/shr0ijr4im87lpxhx96mpyfb97y02p3x-qemu-x86-only-for-vm-tests-2.8.1.1.drv’ failed with exit code 1
```

It will also fail when you use `gtk3.dev` or `gtk2` or `gtk2.dev` (`gettext` and `gnome3.vte` don’t help either).
