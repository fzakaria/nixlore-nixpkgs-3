From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rock64 SD image support
Date: Mon, 19 Feb 2018 04:39:04 +0000
Message-ID: <35166.c366587183@nixpkgs.nixlore.dev>
In-Reply-To: <35166@nixpkgs.nixlore.dev>
References: <35166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35166#issuecomment-366587183
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure enough, using `.config` generated via ayufan's `linux-build` results in a non-failing build. Otherwise I get errors like:

```
In file included from ../sound/soc/codecs/cx20810.c:14:0:
../sound/soc/codecs/cx20810.c:161:26: error: 'cx20810_id' undeclared here (not in a function); did you mean 'cx2081x_id'?
 MODULE_DEVICE_TABLE(i2c, cx20810_id);
                          ^
../include/linux/module.h:223:21: note: in definition of macro 'MODULE_DEVICE_TABLE'
 extern const typeof(name) __mod_##type##__##name##_device_table  \
                     ^~~~
  CC      net/core/rtnetlink.o
../include/linux/module.h:223:27: error: '__mod_i2c__cx20810_id_device_table' aliased to undefined symbol 'cx20810_id'
 extern const typeof(name) __mod_##type##__##name##_device_table  \
                           ^
../sound/soc/codecs/cx20810.c:161:1: note: in expansion of macro 'MODULE_DEVICE_TABLE'
 MODULE_DEVICE_TABLE(i2c, cx20810_id);
 ^~~~~~~~~~~~~~~~~~~
```

```
In file included from ../drivers/devfreq/rockchip_dmc.c:26:0:
../include/linux/devfreq_cooling.h:60:14: warning: 'struct devfreq_cooling_power' declared inside parameter list will not be visible outside of this definition or declaration
       struct devfreq_cooling_power *dfc_power)
              ^~~~~~~~~~~~~~~~~~~~~
  LD      drivers/fmc/built-in.o
  CC [M]  sound/soc/rockchip/rockchip_pdm.o
  CC [M]  drivers/char/tpm/st33zp24/i2c.o
  CC      mm/frontswap.o
  LD      fs/btrfs/built-in.o
  CC [M]  drivers/fmc/fmc-core.o
  CC [M]  fs/btrfs/super.o
  CC [M]  sound/soc/rockchip/rockchip_spdif.o
  CC [M]  crypto/rmd256.o
  CC [M]  crypto/rmd320.o
  LD      drivers/fpga/built-in.o
  CC [M]  drivers/fpga/fpga-mgr.o
  CC [M]  drivers/dma/fsl-edma.o
../drivers/devfreq/rockchip_dmc.c:2280:15: error: variable 'ddr_cooling_power_data' has initializer but incomplete type
 static struct devfreq_cooling_power ddr_cooling_power_data = {
               ^~~~~~~~~~~~~~~~~~~~~
../drivers/devfreq/rockchip_dmc.c:2281:3: error: 'struct devfreq_cooling_power' has no member named 'get_static_power'
  .get_static_power = model_static_power,
   ^~~~~~~~~~~~~~~~
../drivers/devfreq/rockchip_dmc.c:2281:22: warning: excess elements in struct initializer
  .get_static_power = model_static_power,
                      ^~~~~~~~~~~~~~~~~~
../drivers/devfreq/rockchip_dmc.c:2281:22: note: (near initialization for 'ddr_cooling_power_data')
../drivers/devfreq/rockchip_dmc.c:2282:3: error: 'struct devfreq_cooling_power' has no member named 'dyn_power_coeff'
  .dyn_power_coeff = 120,
   ^~~~~~~~~~~~~~~
../drivers/devfreq/rockchip_dmc.c:2282:21: warning: excess elements in struct initializer
  .dyn_power_coeff = 120,
                     ^~~
../drivers/devfreq/rockchip_dmc.c:2282:21: note: (near initialization for 'ddr_cooling_power_data')
../drivers/devfreq/rockchip_dmc.c: In function 'ddr_power_model_simple_init':
../drivers/devfreq/rockchip_dmc.c:2325:24: error: invalid use of undefined type 'struct devfreq_cooling_power'
  ddr_cooling_power_data.dyn_power_coeff = (unsigned long)temp;
                        ^
../drivers/devfreq/rockchip_dmc.c: In function 'rockchip_dmcfreq_probe':
../drivers/devfreq/rockchip_dmc.c:2492:13: warning: passing argument 3 of 'of_devfreq_cooling_register_power' from incompatible pointer type [-Wincompatible-pointer-types]
             &ddr_cooling_power_data);
             ^
In file included from ../drivers/devfreq/rockchip_dmc.c:26:0:
../include/linux/devfreq_cooling.h:59:1: note: expected 'struct devfreq_cooling_power *' but argument is of type 'struct devfreq_cooling_power *'
 of_devfreq_cooling_register_power(struct device_node *np, struct devfreq *df,
 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../drivers/devfreq/rockchip_dmc.c: At top level:
../drivers/devfreq/rockchip_dmc.c:2280:37: error: storage size of 'ddr_cooling_power_data' isn't known
 static struct devfreq_cooling_power ddr_cooling_power_data = {
                                     ^~~~~~~~~~~~~~~~~~~~~~
  CC      kernel/kallsyms.o
  CC [M]  sound/soc/rockchip/rockchip_da7219.o
  CC [M]  net/bridge/br_nf_core.o
make[4]: *** [../scripts/Makefile.build:272: drivers/devfreq/rockchip_dmc.o] Error 1
make[3]: *** [../scripts/Makefile.build:411: drivers/devfreq] Error 2
```
