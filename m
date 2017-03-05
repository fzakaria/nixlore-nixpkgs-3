From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: enable darwin build
Date: Sun, 05 Mar 2017 21:24:10 +0000
Message-ID: <23393.c284263991@nixpkgs.nixlore.dev>
In-Reply-To: <23393@nixpkgs.nixlore.dev>
References: <23393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23393#issuecomment-284263991
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it's looking in a hardcoded place. 

```
/nix/store/51bin2x0i1v9jff0sd98b51hmzv00g0v-cctools-binutils-darwin/bin/ar cru libvex-amd64-darwin.a priv/libvex_amd64_darwin_a-main_globals.o priv/libvex_amd64_darwin_a-main_main.o priv/libvex_amd64_darwin_a-main_util.o priv/libvex_amd64_darwin_a-ir_defs.o priv/libvex_amd64_darwin_a-ir_inject.o priv/libvex_amd64_darwin_a-ir_match.o priv/libvex_amd64_darwin_a-ir_opt.o priv/libvex_amd64_darwin_a-guest_generic_bb_to_IR.o priv/libvex_amd64_darwin_a-guest_generic_x87.o priv/libvex_amd64_darwin_a-guest_x86_helpers.o priv/libvex_amd64_darwin_a-guest_x86_toIR.o priv/libvex_amd64_darwin_a-guest_amd64_helpers.o priv/libvex_amd64_darwin_a-guest_amd64_toIR.o priv/libvex_amd64_darwin_a-guest_ppc_helpers.o priv/libvex_amd64_darwin_a-guest_ppc_toIR.o priv/libvex_amd64_darwin_a-guest_arm_helpers.o priv/libvex_amd64_darwin_a-guest_arm_toIR.o priv/libvex_amd64_darwin_a-guest_arm64_helpers.o priv/libvex_amd64_darwin_a-guest_arm64_toIR.o priv/libvex_amd64_darwin_a-guest_s390_helpers.o priv/libvex_amd64_darwin_a-guest_s390_toIR.o priv/libvex_amd64_darwin_a-guest_mips_helpers.o priv/libvex_amd64_darwin_a-guest_mips_toIR.o priv/libvex_amd64_darwin_a-guest_tilegx_helpers.o priv/libvex_amd64_darwin_a-guest_tilegx_toIR.o priv/libvex_amd64_darwin_a-host_generic_regs.o priv/libvex_amd64_darwin_a-host_generic_simd64.o priv/libvex_amd64_darwin_a-host_generic_simd128.o priv/libvex_amd64_darwin_a-host_generic_simd256.o priv/libvex_amd64_darwin_a-host_generic_maddf.o priv/libvex_amd64_darwin_a-host_generic_reg_alloc2.o priv/libvex_amd64_darwin_a-host_x86_defs.o priv/libvex_amd64_darwin_a-host_x86_isel.o priv/libvex_amd64_darwin_a-host_amd64_defs.o priv/libvex_amd64_darwin_a-host_amd64_isel.o priv/libvex_amd64_darwin_a-host_ppc_defs.o priv/libvex_amd64_darwin_a-host_ppc_isel.o priv/libvex_amd64_darwin_a-host_arm_defs.o priv/libvex_amd64_darwin_a-host_arm_isel.o priv/libvex_amd64_darwin_a-host_arm64_defs.o priv/libvex_amd64_darwin_a-host_arm64_isel.o priv/libvex_amd64_darwin_a-host_s390_defs.o priv/libvex_amd64_darwin_a-host_s390_isel.o priv/libvex_amd64_darwin_a-s390_disasm.o priv/libvex_amd64_darwin_a-host_mips_defs.o priv/libvex_amd64_darwin_a-host_mips_isel.o priv/libvex_amd64_darwin_a-host_tilegx_defs.o priv/libvex_amd64_darwin_a-host_tilegx_isel.o priv/libvex_amd64_darwin_a-tilegx_disasm.o 
ranlib libvex-amd64-darwin.a
make[3]: Leaving directory '/private/var/folders/qv/5k4lhv3n1hg2jk29cj3smtp00000gn/T/nix-build-valgrind-3.12.0.drv-0/valgrind-3.12.0/VEX'
make[2]: Leaving directory '/private/var/folders/qv/5k4lhv3n1hg2jk29cj3smtp00000gn/T/nix-build-valgrind-3.12.0.drv-0/valgrind-3.12.0/VEX'
Making all in coregrind
make[2]: Entering directory '/private/var/folders/qv/5k4lhv3n1hg2jk29cj3smtp00000gn/T/nix-build-valgrind-3.12.0.drv-0/valgrind-3.12.0/coregrind'
make[2]: *** No rule to make target '/usr/include/mach/mach_vm.defs', needed by 'm_mach/mach_vmUser.c'.  Stop.
make[2]: Leaving directory '/private/var/folders/qv/5k4lhv3n1hg2jk29cj3smtp00000gn/T/nix-build-valgrind-3.12.0.drv-0/valgrind-3.12.0/coregrind'
make[1]: *** [Makefile:829: all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/qv/5k4lhv3n1hg2jk29cj3smtp00000gn/T/nix-build-valgrind-3.12.0.drv-0/valgrind-3.12.0'
make: *** [Makefile:698: all] Error 2
builder for ‘/nix/store/8npbhswdy5lkls7lz319v8w5ai42dlrd-valgrind-3.12.0.drv’ failed with exit code 2
```

I'm just running a hydra instance locally it's not related to the official one from nixos.org
