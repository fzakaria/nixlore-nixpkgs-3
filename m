From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] AMDGPU-PRO 17.40 -> 18.03 for use with 4.18 kernel
Date: Mon, 17 Sep 2018 14:34:00 +0000
Message-ID: <46765.c422041630@nixpkgs.nixlore.dev>
In-Reply-To: <46765@nixpkgs.nixlore.dev>
References: <46765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46765#issuecomment-422041630
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the module failed to load due to duplicate `pci_enable_atomic_ops_to_root`.  It was added to the kernel in 4.16, so maybe we should wrap it in `#if LINUX_VERSION_CODE < KERNEL_VERSION(4, 16, 0)` in amd/amdkcl/kcl_pci.c.

Unfortunately the kernel version has an extra `cap_mask` param.  It looks like amdgpu calls it with `PCI_EXP_DEVCAP2_ATOMIC_COMP32 | PCI_EXP_DEVCAP2_ATOMIC_COMP64`.

I can see a few different ways to fix it...

1) rename it to `_kcl_pci_enable_atomic_ops_to_root`.
2) rename it and call the kenel version in >= 4.16, passing those cap mask flags
3) add an #if/#else to the call site, to call the kernel version (with cap_mask) on >= 4.16, wrap the local version with < 4.16

edit: I'd probably go with (2)
