From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel-less profile/module in nixpkgs/nixos?
Date: Tue, 16 Jan 2018 15:46:56 +0000
Message-ID: <33940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33940
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have a `isContainer` flag.
Now there is an [open pull request](https://github.com/NixOS/nixpkgs/pull/33922) to add similar option for paravirtualized kernels.
I think we could need some module, we can include in case we don't want nixos
to handle the kernel/bootloader and instead only provide an init script.

I could imagine the following use cases:

- containers
- paravirtualized xen guest
- some providers that provide their own kernels (i.e. scaleway)
- some ugly embedded hardware, where we use the non-upstream kernel/u-boot provided by the vendor and only manage the nixos userland.

Any suggestions?
cc @dezgeg @andir @NeQuissimus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33940
