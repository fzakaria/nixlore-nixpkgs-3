From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Thu, 23 May 2024 05:08:43 +0000
Message-ID: <9415.c2126243625@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-2126243625
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not proud of this workaround, but if:

* you want to run a NixOS VM that relies on OpenGL (e.g. virtio-gpu-gl), on a non-NixOS machine
* you'd prefer not to require special setup on the host (e.g. wrapping things with NixGL)
* you're happy to just run with the host's QEMU (which has the advantage that it can find the host's OpenGL drivers)
* you want to use `virtualisation.qemu` to control the QEMU flags

... then you can do something horrible and impure like:

```
    qemu.package = pkgs.runCommand "non-nix-qemu" {} ''
      cp -r ${pkgs.qemu_kvm} $out
      chmod +w $out/bin/qemu-kvm
      printf '#!/bin/sh\nqemu-system-x86_64 -enable-kvm "$@"' > $out/bin/qemu-kvm
    '';
```

This wraps `pkgs.qemu_kvm`, and overwrites the `qemu-kvm` binary to just call `qemu-system-x86_64`, which in PATH on a non-NixOS machine is installable with something like `apt install qemu`.

Problems with this approach:
* This is fragile, since there are other binaries in that package that this hack doesn't overwrite.
* This is impure, but I don't mind impurity in this case: after all, my fallback is to build an image and execute it with the host's QEMU anyway.

I'm happy to hear of simpler/more robust approaches to using the host's QEMU, while still using `virtualisation.qemu`.
