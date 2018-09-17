From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] AMDGPU-PRO 17.40 -> 18.03 for use with 4.18 kernel
Date: Mon, 17 Sep 2018 19:58:55 +0000
Message-ID: <46765.rc218206091@nixpkgs.nixlore.dev>
In-Reply-To: <46765.patch.e35666dc9d85@nixpkgs.nixlore.dev>
References: <46765@nixpkgs.nixlore.dev> <46765.patch.e35666dc9d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46765#discussion_r218206091
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amdgpu-pro/patches/0005-pci.patch b/pkgs/os-specific/linux/amdgpu-pro/patches/0005-pci.patch
> @@ -0,0 +1,20 @@
> [...]
> + /**
> +  * pci_enable_atomic_ops_to_root - enable AtomicOp requests to root port
> +@@ -14,7 +14,7 @@
> +  * and/or 128-bit AtomicOp completion), or negative otherwise.
> +  *
> +  */
> +-int pci_enable_atomic_ops_to_root(struct pci_dev *dev, u32 comp_caps)
> ++int _kcl_pci_enable_atomic_ops_to_root(struct pci_dev *dev, u32 comp_caps)

You shouldn't need to rename this.  It should still have the same name with older kernels.
