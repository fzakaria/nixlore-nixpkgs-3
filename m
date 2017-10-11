From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox: Cannot load kernel modules
Date: Wed, 11 Oct 2017 13:23:32 +0000
Message-ID: <30316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30316
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this during stage 1:

```
[...]
[    1.563796] stage-1-init: loading module vboxpci...
[    1.576498] vboxdrv: version magic '4.13.5-hardened SMP mod_unload modversions RANDSTRUCT_PLUGIN_cc0c9ab00428eea6c874f7687a488532a815637be2dc8655e122d1b33405d217' should be '4.13.5-hardened SMP mod_unload modversions RANDSTRUCT_PLUGIN_b9c568d4e1c2302787978e57506e20c1ccc945d7bc10e6ed462bf352adcff778'
[    1.576775] stage-1-init: modprobe: ERROR: could not insert 'vboxpci': Exec format error
[    1.577852] stage-1-init: loading module vboxnetflt...
[    1.590460] vboxdrv: version magic '4.13.5-hardened SMP mod_unload modversions RANDSTRUCT_PLUGIN_cc0c9ab00428eea6c874f7687a488532a815637be2dc8655e122d1b33405d217' should be '4.13.5-hardened SMP mod_unload modversions RANDSTRUCT_PLUGIN_b9c568d4e1c2302787978e57506e20c1ccc945d7bc10e6ed462bf352adcff778'
[    1.590737] stage-1-init: modprobe: ERROR: could not insert 'vboxnetflt': Exec format error
[    1.591792] stage-1-init: loading module vboxnetadp...
[    1.604404] vboxdrv: version magic '4.13.5-hardened SMP mod_unload modversions RANDSTRUCT_PLUGIN_cc0c9ab00428eea6c874f7687a488532a815637be2dc8655e122d1b33405d217' should be '4.13.5-hardened SMP mod_unload modversions RANDSTRUCT_PLUGIN_b9c568d4e1c2302787978e57506e20c1ccc945d7bc10e6ed462bf352adcff778'
[    1.604691] stage-1-init: modprobe: ERROR: could not insert 'vboxnetadp': Exec format error
[    1.605879] stage-1-init: loading module vboxdrv...
[    1.618586] vboxdrv: version magic '4.13.5-hardened SMP mod_unload modversions RANDSTRUCT_PLUGIN_cc0c9ab00428eea6c874f7687a488532a815637be2dc8655e122d1b33405d217' should be '4.13.5-hardened SMP mod_unload modversions RANDSTRUCT_PLUGIN_b9c568d4e1c2302787978e57506e20c1ccc945d7bc10e6ed462bf352adcff778'
[    1.618870] stage-1-init: modprobe: ERROR: could not insert 'vboxdrv': Exec format error
[    1.619081] stage-1-init: running udev...
[...]
```

The issue is that I also have `security.lockKernelModules`, so I can never load those modules after the fact.

I am on the latest 17.09 channel release but I doubt this is a new problem (looking at the commits against Virtualbox). I am probably just the only one running lockKernelModules with Virtualbox :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30316
