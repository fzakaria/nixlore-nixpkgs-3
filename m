From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: enable intel and panfrost native context support
Date: Sun, 20 Dec 2026 09:16:32 +0000
Message-ID: <604863.c7884061962@nixpkgs.nixlore.dev>
In-Reply-To: <604863@nixpkgs.nixlore.dev>
References: <604863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604863#issuecomment-7884061962
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220091632.1j-gNQ0Pl23n29UxRdKCQFPVfGNo23KtLXXXbUUL5Hs@z>

> actually why shouldn't i enable the panfrost too

Hmm... I think panfrost might require this patch currently: [0001-panfrost-Fix-types-of-panfrost_vdrm-functions.patch](https://gitlab.archlinux.org/archlinux/packaging/packages/mesa/-/blob/main/0001-panfrost-Fix-types-of-panfrost_vdrm-functions.patch).

I'm getting this:
```
../src/panfrost/lib/kmod/panfrost_kmod.c:1422:20: error: initialization of 'struct pan_kmod_bo * (*)(struct pan_kmod_dev *, uint32_t,  uint64_t)' {aka 'struct pan_kmod_bo * (*)(struct pan_kmod_dev *, unsigned int,  long long unsigned int)'} from incompatible pointer type 'struct pan_kmod_bo * (*)(struct pan_kmod_dev *, uint32_t,  size_t)' {aka 'struct pan_kmod_bo * (*)(struct pan_kmod_dev *, unsigned int,  unsigned int)'} [-Wincompatible-pointer-types]
 1422 |       .bo_import = panfrost_vdrm_bo_import,
      |                    ^~~~~~~~~~~~~~~~~~~~~~~
../src/panfrost/lib/kmod/panfrost_kmod.c:1422:20: note: (near initialization for '(anonymous).bo_import')
../src/panfrost/lib/kmod/panfrost_kmod.c:1241:1: note: 'panfrost_vdrm_bo_import' declared here
 1241 | panfrost_vdrm_bo_import(struct pan_kmod_dev *dev, uint32_t handle, size_t size)
      | ^~~~~~~~~~~~~~~~~~~~~~~
../src/panfrost/lib/kmod/panfrost_kmod.c: At top level:
../src/panfrost/lib/kmod/panfrost_kmod.c:1494:16: error: initialization of 'struct pan_kmod_bo * (*)(struct pan_kmod_dev *, struct pan_kmod_vm *, uint64_t,  uint32_t)' {aka 'struct pan_kmod_bo * (*)(struct pan_kmod_dev *, struct pan_kmod_vm *, long long unsigned int,  unsigned int)'} from incompatible pointer type 'struct pan_kmod_bo * (*)(struct pan_kmod_dev *, struct pan_kmod_vm *, size_t,  uint32_t)' {aka 'struct pan_kmod_bo * (*)(struct pan_kmod_dev *, struct pan_kmod_vm *, unsigned int,  unsigned int)'} [-Wincompatible-pointer-types]
 1494 |    .bo_alloc = panfrost_vdrm_bo_alloc,
      |                ^~~~~~~~~~~~~~~~~~~~~~
../src/panfrost/lib/kmod/panfrost_kmod.c:1494:16: note: (near initialization for 'panfrost_virtio_gpu_ops.bo_alloc')
../src/panfrost/lib/kmod/panfrost_kmod.c:1302:1: note: 'panfrost_vdrm_bo_alloc' declared here
 1302 | panfrost_vdrm_bo_alloc(struct pan_kmod_dev *dev,
      | ^~~~~~~~~~~~~~~~~~~~~~
../src/panfrost/lib/kmod/panfrost_kmod.c:1596:16: error: initialization of 'struct pan_kmod_bo * (*)(struct pan_kmod_dev *, struct pan_kmod_vm *, uint64_t,  uint32_t)' {aka 'struct pan_kmod_bo * (*)(struct pan_kmod_dev *, struct pan_kmod_vm *, long long unsigned int,  unsigned int)'} from incompatible pointer type 'struct pan_kmod_bo * (*)(struct pan_kmod_dev *, struct pan_kmod_vm *, size_t,  uint32_t)' {aka 'struct pan_kmod_bo * (*)(struct pan_kmod_dev *, struct pan_kmod_vm *, unsigned int,  unsigned int)'} [-Wincompatible-pointer-types]
 1596 |    .bo_alloc = panfrost_vdrm_bo_alloc,
      |                ^~~~~~~~~~~~~~~~~~~~~~
../src/panfrost/lib/kmod/panfrost_kmod.c:1596:16: note: (near initialization for 'panfrost_vpipe_ops.bo_alloc')
../src/panfrost/lib/kmod/panfrost_kmod.c:1302:1: note: 'panfrost_vdrm_bo_alloc' declared here
 1302 | panfrost_vdrm_bo_alloc(struct pan_kmod_dev *dev,
      | ^~~~~~~~~~~~~~~~~~~~~~
```

~~I'm building with the patch now to test.~~ It works!
