From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vagrant has the wrong version of libruby included
Date: Thu, 30 Nov 2017 07:10:10 +0000
Message-ID: <32190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32190
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to use vagrant with virtualbox after the 4.14 kernel upgrade, which with the 4.14 kernel upgrade forced a newer version of virtualbox which forced a newer version of vagrant. And somewhere in that vagrant upgrade this happened.

I'm on the latest nixos-unstable from nixpkgs.

### Steps to reproduce
So I have this Vagrantfile (that I can't share and haven't had time to write a simpler one to be able to share) but it begins with `require 'ffi'` and then there's a bunch of ruby to describe this host.

I have enabled vbox and installed relevant packages like this:
```
virtualisation.virtualbox.host.enable = true;
users.extraUsers.etu.extraGroups = [ "vboxusers" ];
environment.systemPackages = with pkgs; [
  chefdk
  vagrant
];
```

And when I run `vagrant up` in the directory with the `Vagrantfile` I get the following message:
```
Ignoring ffi-1.9.18 because its extensions are not built.  Try: gem pristine ffi --version 1.9.18
Ignoring unf_ext-0.0.7.4 because its extensions are not built.  Try: gem pristine unf_ext --version 0.0.7.4
Ignoring wdm-0.1.1 because its extensions are not built.  Try: gem pristine wdm --version 0.1.1
There was an error loading a Vagrantfile. The file being loaded
and the error message are shown below. This is usually caused by
a syntax error.

Path: /home/etu/tvnu/dev-environment/php7-dev-vm/Vagrantfile
Line number: 0
Message: LoadError: libruby.so.2.4: cannot open shared object file: No such file or directory - 
/nix/store/387j97vb4l7ixac342zwl55mwg00s58p-vagrant-2.0.1/opt/vagrant/embedded/gems/gems/ffi-1.9.18/lib/ffi_c.so
```

The warnings (Ignoring ffi, unf_ext, wdm) doesn't seem to be an error in itself looking at this: https://github.com/NixOS/nixpkgs/issues/25640, so this might as well be related: https://github.com/NixOS/nixpkgs/pull/30094

ldd seems to think that two libs are missing at least.
```
$ ldd /nix/store/387j97vb4l7ixac342zwl55mwg00s58p-vagrant-2.0.1/opt/vagrant/embedded/gems/gems/ffi-1.9.18/lib/ffi_c.so
        linux-vdso.so.1 (0x00007ffcaa30c000)
        libruby.so.2.4 => not found
        libffi.so.6 => not found
        libpthread.so.0 => /nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib/libpthread.so.0 (0x00007f0508488000)
        librt.so.1 => /nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib/librt.so.1 (0x00007f0508280000)
        libdl.so.2 => /nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib/libdl.so.2 (0x00007f050807c000)
        libcrypt.so.1 => /nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib/libcrypt.so.1 (0x00007f0507e44000)
        libm.so.6 => /nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib/libm.so.6 (0x00007f0507af8000)
        libc.so.6 => /nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib/libc.so.6 (0x00007f0507745000)
        /nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib64/ld-linux-x86-64.so.2 (0x00007f05088c8000)
```

And if I look around in that package for the libs:
```
$ ls -l /nix/store/387j97vb4l7ixac342zwl55mwg00s58p-vagrant-2.0.1/opt/vagrant/embedded/lib/
total 28
lrwxrwxrwx 1 root root 72 Jan  1  1970 libffi.so.6 -> /nix/store/506gd9a9sijwi2ga2fjh12vwp39f3dsw-libffi-3.2.1/lib/libffi.so.6
lrwxrwxrwx 1 root root 69 Jan  1  1970 libruby.so -> /nix/store/6gm9lm7f2ingqiw0gnhwwngw444y4yxi-ruby-2.3.5/lib/libruby.so
lrwxrwxrwx 1 root root 73 Jan  1  1970 libruby.so.2.3 -> /nix/store/6gm9lm7f2ingqiw0gnhwwngw444y4yxi-ruby-2.3.5/lib/libruby.so.2.3
lrwxrwxrwx 1 root root 75 Jan  1  1970 libruby.so.2.3.0 -> /nix/store/6gm9lm7f2ingqiw0gnhwwngw444y4yxi-ruby-2.3.5/lib/libruby.so.2.3.0
lrwxrwxrwx 1 root root 75 Jan  1  1970 libruby-static.a -> /nix/store/6gm9lm7f2ingqiw0gnhwwngw444y4yxi-ruby-2.3.5/lib/libruby-static.a
lrwxrwxrwx 1 root root 68 Jan  1  1970 pkgconfig -> /nix/store/6gm9lm7f2ingqiw0gnhwwngw444y4yxi-ruby-2.3.5/lib/pkgconfig
lrwxrwxrwx 1 root root 63 Jan  1  1970 ruby -> /nix/store/6gm9lm7f2ingqiw0gnhwwngw444y4yxi-ruby-2.3.5/lib/ruby
```

It seems like the `libruby` expected is the wrong version, the `libffi` isn't though.

Funny things with the dates on my files in nix-store, should it be like that?

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.12, NixOS, 18.03.git.a2bebdd6ced (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre120398.aeff3080d0"`
 - nixpkgs: `/etc/nixos/nixpkgs`

On commit `4cbbecc85dbc5a040f2e4111093d30337718996a` on `nixos-unstable`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32190
