From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tracking] aarch64 build on Packet Type 2A
Date: Mon, 13 Nov 2017 12:40:42 +0000
Message-ID: <31606.c343907214@nixpkgs.nixlore.dev>
In-Reply-To: <31606@nixpkgs.nixlore.dev>
References: <31606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31606#issuecomment-343907214
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for image building, here's my recollection of what needs to be done:
- [x] Figure out how to run KVM virtual machines on those servers
- [x] Figure out whether to use `make-disk-image.nix` or my `sd-image.nix` image building infra
    - `make-disk-image.nix` (I expect this is the better solution):
         - depends on KVM
         - also depends on lkl which has bunch of arch-specific stuff
         - can already build images that do legacy booting with GRUB on x86, presumably easy to convert to EFI grub
    - `sd-image.nix`
        - doesn't need KVM
        - doesn't do GRUB (currently)
        - grub-install (even for EFI) might not like being run without root
        - the GRUB config generator probably doesn't like being run in Nix builder context without major surgery
              - in theory could just hand-write an initial grub.cfg, but sounds like maintenance disaster
 - [ ] Figure out what options to make the GRUB output its menu over the serial console for recovering (IIRC it didn't with what NixOS currently writes to grub.cfg)
