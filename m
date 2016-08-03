From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gma500_gfx
Date: Wed, 03 Aug 2016 23:57:18 +0000
Message-ID: <14727.c237411451@nixpkgs.nixlore.dev>
In-Reply-To: <14727@nixpkgs.nixlore.dev>
References: <14727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14727#issuecomment-237411451
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, most probably. I’m now waiting for the kernel to recompile on my mom’s Intel™ Atom® running @ 1.6 GHz… Not really that convenient. :smiley:

Compare Debian:
```
m@debian% modinfo gma500_fgx
filename:       /lib/modules/3.16.0-4-amd64/kernel/drivers/gpu/drm/gma500/gma500_gfx.ko
license:        GPL
description:    DRM driver for the Intel GMA500, GMA600, GMA3600, GMA3650
author:         Alan Cox <alan@linux.intel.com> and others
alias:          pci:v00008086d00000BEFsv*sd*bc*sc*i*
alias:          pci:v00008086d00000BEEsv*sd*bc*sc*i*
alias:          pci:v00008086d00000BEDsv*sd*bc*sc*i*
alias:          pci:v00008086d00000BECsv*sd*bc*sc*i*
alias:          pci:v00008086d00000BEBsv*sd*bc*sc*i*
alias:          pci:v00008086d00000BEAsv*sd*bc*sc*i*
alias:          pci:v00008086d00000BE9sv*sd*bc*sc*i*
alias:          pci:v00008086d00000BE8sv*sd*bc*sc*i*
alias:          pci:v00008086d00000BE7sv*sd*bc*sc*i*
alias:          pci:v00008086d00000BE6sv*sd*bc*sc*i*
alias:          pci:v00008086d00000BE5sv*sd*bc*sc*i*
alias:          pci:v00008086d00000BE4sv*sd*bc*sc*i*
alias:          pci:v00008086d00000BE3sv*sd*bc*sc*i*
alias:          pci:v00008086d00000BE2sv*sd*bc*sc*i*
alias:          pci:v00008086d00000BE1sv*sd*bc*sc*i*
alias:          pci:v00008086d00000BE0sv*sd*bc*sc*i*
alias:          pci:v00008086d00004108sv*sd*bc*sc*i*
alias:          pci:v00008086d00004107sv*sd*bc*sc*i*
alias:          pci:v00008086d00004106sv*sd*bc*sc*i*
alias:          pci:v00008086d00004105sv*sd*bc*sc*i*
alias:          pci:v00008086d00004104sv*sd*bc*sc*i*
alias:          pci:v00008086d00004103sv*sd*bc*sc*i*
alias:          pci:v00008086d00004102sv*sd*bc*sc*i*
alias:          pci:v00008086d00004101sv*sd*bc*sc*i*
alias:          pci:v00008086d00004100sv*sd*bc*sc*i*
alias:          pci:v00008086d00008109sv*sd*bc*sc*i*
alias:          pci:v00008086d00008108sv*sd*bc*sc*i*
depends:        drm,drm_kms_helper,i2c-core,video,i2c-algo-bit
intree:         Y
vermagic:       3.16.0-4-amd64 SMP mod_unload modversions
```
with NixOS:
```
m@nixos% modinfo gma500_fgx
filename:       /run/booted-system/kernel-modules/lib/modules//4.4.13/kernel/drivers/gpu/drm/gma500/gma500_gfx.ko.xz
license:        GPL
description:    DRM driver for the Intel GMA500, GMA600, GMA3600, GMA3650
author:         Alan Cox <alan@linux.intel.com> and others
alias:          pci:v00008086d00008109sv*sd*bc*sc*i*
alias:          pci:v00008086d00008108sv*sd*bc*sc*i*
depends:        drm,drm_kms_helper,i2c-core,video,i2c-algo-bit
intree:         Y
vermagic:       4.4.13 SMP mod_unload modversions
```
A _lot_ less aliases.

In kernel config, the Debian above has:
```
CONFIG_DRM_GMA500=m
CONFIG_DRM_GMA600=y
CONFIG_DRM_GMA3600=y
```
… while we have:
```
CONFIG_DRM_GMA500=m
# CONFIG_DRM_GMA600 is not set
# CONFIG_DRM_GMA3600 is not set
```
I changed this, and am currently waiting. And waiting… And waiting… :smile_cat:
