From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Mon, 06 May 2019 00:24:13 +0000
Message-ID: <60943.c489476486@nixpkgs.nixlore.dev>
In-Reply-To: <60943@nixpkgs.nixlore.dev>
References: <60943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60943#issuecomment-489476486
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current state of this PR, the tests pass for me. The precondition is enabling nested KVM on the build machine, by adding `options kvm-intel nested=Y` (or kvm-amd) to `boot.extraModprobeConfig`.

Needed changes were:
- The `vboxsf` mount error (and resulting kernel panic) was fixed by ensuring that `mount.vboxsf` has glibc in `RUNPATH`. The actual errors from mount were somehow lost in buffers once the kernel panicked from init exiting. Along the way I refactored the additions package, with a side effect that `RUNPATH` stripping is now done as it should be.
- Two issues due to `dlopen()` of libdbus failing (in VBoxService and systemd-detect-virt) were fixed by adding libdbus to `LD_LIBRARY_PATH`.
- The GUI test was fixed by updating the key sequence sent to the VirtualBox Manager to start the VM.
- Added the needed `cpu` option for qemu-kvm to enable nested virtualization, and comments to the top of the file explaining the requirement for the build machine.
