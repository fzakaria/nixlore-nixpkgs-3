From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: x86_64-linux packages that have never built successfully on Hydra
Date: Fri, 25 Sep 2026 20:58:56 +0000
Message-ID: <566956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566956
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260925205856.inCbjO7CalmlejA6F8U16EhtaGdAjfRbZEOyh59j0vw@z>

_Other tracking issues from the same series:_

- https://github.com/NixOS/nixpkgs/issues/565344
- https://github.com/NixOS/nixpkgs/issues/563742

The following `x86_64-linux` packages have never been built successfully on Hydra. To clean up our CI and package set, we need help resolving these.

For each package, the solution will likely be one of the following:

- **Fix the build**: If the package is intended to work on `x86_64-linux`, fix the package by patching the source or adjusting dependencies/build inputs.
- **Restrict the platforms**: If the software fundamentally does not support x86_64-linux, remove x86_64-linux from `meta.platforms` or add x86_64-linux to `meta.badPlatforms`.
- **Mark as broken**: If the package is intended to support x86_64-linux but currently fails to build there and there is no immediate fix, keep x86_64-linux in `meta.platforms` and set `meta.broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64;`.

Some of these packages might be broken across other platforms or across all platforms, so that is also worth investigating.

* [ ] [dart_frog_cli](https://hydra.nixos.org/build/345242035) @KristijanZic
* [ ] [freebsd.xf86-video-scfb](https://hydra.nixos.org/build/345248892)
* [ ] [gnat16Packages.gpr2](https://hydra.nixos.org/build/345252041) @heijligen
* [ ] [haskellPackages.miso-examples](https://hydra.nixos.org/build/345271434)
* [ ] [jaspr_cli](https://hydra.nixos.org/build/345285239) @KristijanZic
* [ ] [linuxKernel.packages.linux_5_10.tuxedo-drivers](https://hydra.nixos.org/build/345761098) @aprilthepink @blanky0230 @Keksgesicht @xaverdh @XBagon @wetisobe
* [ ] [linuxKernel.packages.linux_6_12.mbp2018-bridge-drv](https://hydra.nixos.org/build/346536797) @hlolli
* [ ] [linuxKernel.packages.linux_6_18.mbp2018-bridge-drv](https://hydra.nixos.org/build/346537003) @hlolli
* [ ] [linuxKernel.packages.linux_6_18.vmm_clock](https://hydra.nixos.org/build/346537100) @qbit
* [ ] [linuxKernel.packages.linux_6_6.mbp2018-bridge-drv](https://hydra.nixos.org/build/345762080) @hlolli
* [x] [linuxKernel.packages.linux_7_2.ajantv2](https://hydra.nixos.org/build/346537136) @lukegb
* [ ] [linuxKernel.packages.linux_7_2.chipsec](https://hydra.nixos.org/build/346537237) @JohnAZoidberg @erdnaxe @staslyakhov
* [ ] [linuxKernel.packages.linux_7_2.facetimehd](https://hydra.nixos.org/build/346537167) @womfoo @kraem https://github.com/NixOS/nixpkgs/pull/554322
* [ ] [linuxKernel.packages.linux_7_2.gasket](https://hydra.nixos.org/build/346537172) @kylehendricks #580334
* [ ] [linuxKernel.packages.linux_7_2.lkrg](https://hydra.nixos.org/build/346537202) @chivay
* [x] [linuxKernel.packages.linux_7_2.lttng-modules](https://hydra.nixos.org/build/346537204) @bjornfor (https://github.com/NixOS/nixpkgs/pull/577900)
* [ ] [linuxKernel.packages.linux_7_2.mbp2018-bridge-drv](https://hydra.nixos.org/build/346537207) @hlolli
* [ ] [linuxKernel.packages.linux_7_2.nvidia_x11_beta_open](https://hydra.nixos.org/build/346537335) @NickCao
* [ ] [linuxKernel.packages.linux_7_2.nvidia_x11_vulkan_beta_open](https://hydra.nixos.org/build/346537235) @NickCao
* [ ] [linuxKernel.packages.linux_7_2.rtl8189es](https://hydra.nixos.org/build/346537260) @danielfullmer
* [ ] [linuxKernel.packages.linux_7_2.rtl8189fs](https://hydra.nixos.org/build/346537263) @puffnfresh
* [ ] [linuxKernel.packages.linux_7_2.rtl8821cu](https://hydra.nixos.org/build/346537265) @contrun
* [ ] [linuxKernel.packages.linux_7_2.rtl88x2bu](https://hydra.nixos.org/build/346537266) @otavio @claymorwan
* [x] [linuxKernel.packages.linux_7_2.tp_smapi](https://hydra.nixos.org/build/346537286) https://github.com/NixOS/nixpkgs/pull/565825
* [ ] [linuxKernel.packages.linux_7_2.tsme-test](https://hydra.nixos.org/build/346537290) @lynatic1337
* [ ] [linuxKernel.packages.linux_7_2.vmm_clock](https://hydra.nixos.org/build/346537312) @qbit
* [x] [llvmPackages_23.clang-manpages](https://hydra.nixos.org/build/345298008) https://github.com/NixOS/nixpkgs/pull/567728
* [x] [llvmPackages_23.lldb-manpages](https://hydra.nixos.org/build/345890691) https://github.com/NixOS/nixpkgs/pull/567728
* [x] [llvmPackages_23.llvm-manpages](https://hydra.nixos.org/build/345298107) https://github.com/NixOS/nixpkgs/pull/567728
* [ ] [llvmPackages_23.openmp](https://hydra.nixos.org/build/345298115) @RossComputerGuy @alyssais @Ericson2314 @emilazy @peterwaller-arm @rrbutani @balsoft @andir @pyrox0
* [ ] [mono_repo](https://hydra.nixos.org/build/345305800) @KristijanZic
* [ ] [netbsd.locale](https://hydra.nixos.org/build/345307969) @alyssais
* [ ] [netbsd.make](https://hydra.nixos.org/build/345307974) https://github.com/NixOS/nixpkgs/pull/565687
* [ ] [netbsd.man](https://hydra.nixos.org/build/345307985) @alyssais
* [ ] [openbsd.cap_mkdb](https://hydra.nixos.org/build/345319389)
* [ ] [openbsd.mount](https://hydra.nixos.org/build/345319430)
* [ ] [openbsd.pfctl](https://hydra.nixos.org/build/345319409)
* [ ] [openbsd.su](https://hydra.nixos.org/build/345319414)
* [ ] [openbsd.sysctl](https://hydra.nixos.org/build/345319439)
* [ ] [pkgsRocm.vtk_9_6](https://hydra.nixos.org/build/346775180) @qbisi
* [x] [python313Packages.line-profiler](https://hydra.nixos.org/build/345354136) https://github.com/NixOS/nixpkgs/pull/578202
* [x] [python314Packages.aiohttp-client-cache](https://hydra.nixos.org/build/345374353) @seirl https://github.com/NixOS/nixpkgs/pull/571402/changes/a5b995db619122f0c81b6e46af3f68e7ce3d411d
* [ ] [python314Packages.aiokef](https://hydra.nixos.org/build/345374351) @fabaff
* [x] [python314Packages.base64io](https://hydra.nixos.org/build/345377078) https://github.com/NixOS/nixpkgs/pull/566228
* [ ] [python314Packages.class-doc](https://hydra.nixos.org/build/345378332) @gador #578350
* [ ] [python314Packages.dbt-common](https://hydra.nixos.org/build/345379650)
* [ ] [python314Packages.elastic-apm](https://hydra.nixos.org/build/345381417) @fabaff
* [ ] [python314Packages.graphite-web](https://hydra.nixos.org/build/345383760) @basvandijk
* [x] [python314Packages.libbs](https://hydra.nixos.org/build/345387158) @spencerpogo removed (https://github.com/NixOS/nixpkgs/pull/554851/changes/c9403e7fd96d57847283fcff81ed22b378f72e54)
* [x] [python314Packages.line-profiler](https://hydra.nixos.org/build/345387431) https://github.com/NixOS/nixpkgs/pull/578202
* [x] [python314Packages.nuitka](https://hydra.nixos.org/build/345391056) https://github.com/NixOS/nixpkgs/pull/567148
* [ ] [python314Packages.opentelemetry-instrumentation-urllib3](https://hydra.nixos.org/build/345391675) @natsukium
* [ ] [python314Packages.opytimark](https://hydra.nixos.org/build/345391776) @firefly-cpp
* [ ] [python314Packages.plum-py](https://hydra.nixos.org/build/345392920) @dnr
* [ ] [python314Packages.python-fx](https://hydra.nixos.org/build/345397215) @fabaff
* [ ] [python314Packages.requirements-detector](https://hydra.nixos.org/build/345398789) @kamadorueda
* [ ] [python314Packages.snowflake-connector-python](https://hydra.nixos.org/build/345400411)
* [x] [tcl9Packages.tclx](https://hydra.nixos.org/build/345423314) @KoviRobi @fgaz
* [ ] [tests.build-environment-info](https://hydra.nixos.org/build/345424627)
* [ ] [tests.cc-wrapper.gccTests.gccMultiStdenv](https://hydra.nixos.org/build/345424806)
* [ ] [webdev](https://hydra.nixos.org/build/345438542) @KristijanZic

Note: `postgresql19Packages.*` are currently expected to fail. They should only be added to this list once PostgreSQL 19 is out of beta.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566956
