From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: Do not allow missing kernel modules in initrd
Date: Wed, 13 Jan 2021 10:54:08 +0000
Message-ID: <78430.c759370566@nixpkgs.nixlore.dev>
In-Reply-To: <78430@nixpkgs.nixlore.dev>
References: <78430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78430#issuecomment-759370566
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ git grep vmw_balloon | cat
> nixos/modules/profiles/all-hardware.nix:      "mptspi" "vmw_balloon" "vmwgfx" "vmw_vmci" "vmw_vsock_vmci_transport" "vmxnet3" "vsock"
> ```

Strange, I didn't find it, maybe was in the wrong directory.

> So we make such parts conditional, I guess. `linux/latest/source/drivers/misc/Kconfig` says that this particular module only makes sense on x86.
> 
> > depends on VMWARE_VMCI && X86 && HYPERVISOR_GUEST

Yes this module should only be added conditional on the target arch then.

Actually according to [the last succeeding build](https://nix-cache.s3.amazonaws.com/log/09w1wqcclc75sfnfrj9xg68nrki26pyx-linux-5.4.88-modules-shrunk.drv) all of these probably don't work on aarch:  
``` "vmw_balloon" "vmwgfx" "vmw_vmci" "vmw_vsock_vmci_transport" "hv_storvsc"  ```
