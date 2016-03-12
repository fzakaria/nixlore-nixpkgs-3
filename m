From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transparent VM-based cross-platform evaluation of nixpkgs
Date: Sat, 12 Mar 2016 20:33:23 +0000
Message-ID: <12039.c195805233@nixpkgs.nixlore.dev>
In-Reply-To: <12039@nixpkgs.nixlore.dev>
References: <12039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12039#issuecomment-195805233
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build hook mechanism already exists and is made for distributing builds to computers which already have a nix-daemon running.

The question of cross-compilation is a bit harder, and would require a way to register in the `nix.conf` file, a reference to an emulation platform, whether this is `libvirt` or `qemu`.

Basically, the cross-compilation problem can be separated in 3 stages:
1. Cross-compile on the current environment.
2. Cross-compile on a managed environment.
3. Compile on a remote computer.

(1) is extremely hard, mostly because none of the packages get it right, or they never considered it.
(2) is difficult, as it requires to manage another build environment, and to bridge the operations necessary for building.
(3) is easy as it is already implemented under the form of a build hook.

Currently we have a few packages with (1), and are able to distribute builds (3).  Sadly, so far we have no good solution for cross compiling the nix daemon yet (not 1), and if the targeted environment is not a capable of compiling (not 3), then we are left with a gap for doing cross-compilation.

I definitely think that we can add a `chroot-hook` to the Nix daemon, which can be used to manage an environment which will allow us to cross-compile.

Note, `runInLinuxVM` is nice, but as opposed to (2) and (3), the result of your compilation will get a different hash as the hash that you would expect to have if your were to build natively.  Which I why I would recommend to have a `chroot-hook` for some systems in the nix.conf, as this will allow us to blend cross-compiled builds in managed environment, as-if they were compiled natively.
