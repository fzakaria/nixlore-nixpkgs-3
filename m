From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build qemu-vm without KVM. Require KVM only for execution of VM.
Date: Sat, 28 Feb 2015 03:30:26 +0000
Message-ID: <6498.c76508075@nixpkgs.nixlore.dev>
In-Reply-To: <6498@nixpkgs.nixlore.dev>
References: <6498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6498#issuecomment-76508075
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it makes sense now! So the qemu binary won't even run on non-KVM systems, even if you're just creating a disk image? (Did you try adding -no-kvm to the disk-image-creating command?) Thanks for fixing this.

I still have a comment asking why you're adding -no-kvm to QEMU_OPTS, which looks like it's only used when the VM is run. (Indeed, it might be desirable to run the VM on non-KVM systems, but that seems like a separate issue...? From what you say, it sounds like the command won't run anyway on non-KVM systems because it's from pkgs.qemu_kvm.)

Since I've never touched this stuff... @bluescreen303 or @edolstra, are you happy with the VM module depending on both qemu and qemu_kvm, with the benefit that it can be built on non-KVM systems? If so I guess I will merge it.
