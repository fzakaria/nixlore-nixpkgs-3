From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Wed, 16 Sep 2020 03:15:07 +0000
Message-ID: <75079.c693144601@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-693144601
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@newkozlukov What problem do you think it would solve for the PyTorch derivation to declare an `LD_LIBRARY_PATH` environment variable?

* It would not obviate the need to edit the system configuration. Fundamentally, something needs to tell the Nvidia kernel driver to load (and which one: `nvidia`, `nvidiaBeta`, `nvidiaLegacy304`, `nvidiaLegacy340`, or `nvidiaLegacy390`).

* It would not retain the PyTorch derivation’s independence from the kernel version and Nvidia driver version that allows the extra rebuilds to be avoided. PyTorch would need to know these things in order to tell you what to set the variable to!

* It would not work outside of a build environment that runs setup hooks. For example, you would be unable to install a PyTorch using application with `nix-env`.

Fundamentally, if PyTorch knew where to look for the Nvidia library, it would just *look there*; there’d be no reason for it to *ask its dependents to set an environment variable override that forces it* to look there. But it doesn’t know, so we configure a symlink to help it—the same symlink that’s used by every OpenGL application in nixpkgs, for exactly the same reason.

The only reason anyone is even talking about the environment variable override is that it’s too easy to misconfigure the system with the symlink missing. That’s easy to fix.
