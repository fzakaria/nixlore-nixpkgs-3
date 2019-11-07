From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Fix/clean up various ibus-engines
Date: Thu, 07 Nov 2019 22:35:18 +0000
Message-ID: <71442.c551297752@nixpkgs.nixlore.dev>
In-Reply-To: <71442@nixpkgs.nixlore.dev>
References: <71442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71442#issuecomment-551297752
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installed tests seem to be failing at the moment:

```
machine: must succeed: gnome-desktop-testing-runner  -d '/nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/share'
machine #
machine # (/nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-engine-switch:1200): IBUS-CRITICAL **: 22:23:28.055: ibus_bus_call_sync: assertion 'ibus_bus_is_connected (bus)' failed
machine # [   20.040629] do_trap: 1 callbacks suppressed
machine # [   20.040632] traps: ibus-engine-swi[1200] trap int3 ip:7fac2e81dc75 sp:7ffcabaebfc0 error:0 in libglib-2.0.so.0.6200.1[7fac2e7e4000+80000]
machine # [   19.949938] systemd[1]: Created slice system-systemd\x2dcoredump.slice.
machine # [   19.961307] systemd[1]: Started Process Core Dump (PID 1202/UID 0).
machine # [   20.541447] gnome-desktop-testing-runner[1198]: FAIL: flatpak/ibus-engine-switch.test (Child process killed by signal 5)
machine # [   20.566825] systemd-coredump[1203]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
machine # [   20.573043] systemd-coredump[1203]: Process 1200 (ibus-engine-swi) of user 0 dumped core.
machine # [   20.593256] systemd[1]: systemd-coredump@0-1202-0.service: Succeeded.
machine # (/nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-inputcontext-create:1205): GLib-GIO-CRITICAL **: 22:23:28.748: g_dbus_connection_call_internal: assertion 'G_IS_DBUS_CONNECTION (connection)' failed
machine #
machine # [   20.734501] traps: ibus-inputconte[1205] trap int3 ip:7ff194fdfc75 sp:7ffe10edcdd0 error:0 in libglib-2.0.so.0.6200.1[7ff194fa6000+80000]
machine # [   20.646789] systemd[1]: Started Process Core Dump (PID 1211/UID 0).
machine # [   21.067351] gnome-desktop-testing-runner[1198]: FAIL: flatpak/ibus-inputcontext-create.test (Child process killed by signal 5)
machine # [   21.089903] systemd-coredump[1212]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
machine # [   21.095815] systemd-coredump[1212]: Process 1205 (ibus-inputconte) of user 0 dumped core.
machine # [   21.119609] systemd[1]: systemd-coredump@1-1211-0.service: Succeeded.
machine #
machine # (/nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-factory:1214): IBUS-CRITICAL **: 22:23:29.292: ibus_factory_new: assertion 'G_IS_DBUS_CONNECTION (connection)' failed
machine # [   21.279024] traps: ibus-factory[1214] trap int3 ip:7fb187562c75 sp:7fff009d63f0 error:0 in libglib-2.0.so.0.6200.1[7fb187529000+80000]
machine # [   21.203275] systemd[1]: Started Process Core Dump (PID 1221/UID 0).
machine # [   21.615804] gnome-desktop-testing-runner[1198]: FAIL: flatpak/ibus-factory.test (Child process killed by signal 5)
machine # [   21.641508] systemd-coredump[1222]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
machine # [   21.648878] systemd-coredump[1222]: Process 1214 (ibus-factory) of user 0 dumped core.
machine #
machine # (/nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-configservice:1224): IBUS-CRITICAL **: 22:23:29.820: ibus_config_service_new: assertion 'G_IS_DBUS_CONNECTION (connection)' failed
machine # [   21.805027] traps: ibus-configserv[1224] trap int3 ip:7fb8a2223c75 sp:7ffcbe916da0 error:0 in libglib-2.0.so.0.6200.1[7fb8a21ea000+80000]
machine # [   21.674715] systemd[1]: systemd-coredump@2-1221-0.service: Succeeded.
machine # [   21.716889] systemd[1]: Started Process Core Dump (PID 1227/UID 0).
machine # [   22.160533] gnome-desktop-testing-runner[1198]: FAIL: flatpak/ibus-configservice.test (Child process killed by signal 5)
machine # [   22.186699] systemd-coredump[1231]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
machine # [   22.192996] systemd-coredump[1231]: Process 1224 (ibus-configserv) of user 0 dumped core.
machine # [   22.211027] systemd[1]: systemd-coredump@3-1227-0.service: Succeeded.
machine #
machine # ** (/nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-bus:1233): WARNING **: 22:23:30.375: Not connected to ibus-daemon
machine # [   22.360749] traps: ibus-bus[1233] trap int3 ip:7f24f18a4c75 sp:7ffc54d9ceb0 error:0 in libglib-2.0.so.0.6200.1[7f24f186b000+80000]
machine # [   22.287361] systemd[1]: Started Process Core Dump (PID 1239/UID 0).
machine # [   22.801921] gnome-desktop-testing-runner[1198]: FAIL: flatpak/ibus-bus.test (Child process killed by signal 5)
machine # [   22.833272] systemd-coredump[1240]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
machine # [   22.839758] systemd-coredump[1240]: Process 1233 (ibus-bus) of user 0 dumped core.
machine # [   22.862416] systemd[1]: systemd-coredump@4-1239-0.service: Succeeded.
machine # [   22.877867] gnome-desktop-testing-runner[1198]: PASS: flatpak/ibus-keynames.test
machine # **
machine # IBUS:ERROR:ibusconfig.c:333:ibus_config_new_async: assertion failed: (G_IS_DBUS_CONNECTION (connection))
machine # [   22.979814] systemd[1]: Started Process Core Dump (PID 1250/UID 0).
machine # [   23.398322] gnome-desktop-testing-runner[1198]: FAIL: flatpak/ibus-config.test (Child process killed by signal 6)
machine # [   23.422856] systemd-coredump[1251]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
machine # [   23.430031] systemd-coredump[1251]: Process 1248 (ibus-config) of user 0 dumped core.
machine # [   23.444975] systemd[1]: systemd-coredump@5-1250-0.service: Succeeded.
machine # [   23.457119] gnome-desktop-testing-runner[1198]: PASS: flatpak/ibus-share.test
machine # [   23.747784] gnome-desktop-testing-runner[1198]: PASS: flatpak/ibus-util.test
machine #
machine # (/nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-inputcontext:1261): IBUS-CRITICAL **: 22:23:31.933: ibus_bus_call_sync: assertion 'ibus_bus_is_connected (bus)' failed
machine # [   23.917626] traps: ibus-inputconte[1261] trap int3 ip:7ffab6a32c75 sp:7ffc73facc50 error:0 in libglib-2.0.so.0.6200.1[7ffab69f9000+80000]
machine # [   23.819277] systemd[1]: Started Process Core Dump (PID 1263/UID 0).
machine # [   24.215727] gnome-desktop-testing-runner[1198]: FAIL: flatpak/ibus-inputcontext.test (Child process killed by signal 5)
machine # [   24.241155] systemd-coredump[1264]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
machine # [   24.246436] systemd-coredump[1264]: Process 1261 (ibus-inputconte) of user 0 dumped core.
machine # [   24.264670] systemd[1]: systemd-coredump@6-1263-0.service: Succeeded.
machine # [   24.275318] gnome-desktop-testing-runner[1198]: PASS: flatpak/ibus-serializable.test
machine # [   24.308327] gnome-desktop-testing-runner[1198]: PASS: flatpak/ibus-registry.test
machine #
machine # ** (/nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose:1280): CRITICAL **: 22:23:33.103: ibus-daemon is not running.
machine # [   25.087208] traps: ibus-compose[1280] trap int3 ip:7fde98839c75 sp:7ffd15501ce0 error:0 in libglib-2.0.so.0.6200.1[7fde98800000+80000]
machine # [   24.990614] systemd[1]: Started Process Core Dump (PID 1282/UID 0).
machine # [   25.001409] gnome-desktop-testing-runner[1198]: Executing: flatpak/ibus-compose-locales.test
machine # /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose-locales: line 12:  1280 Trace/breakpoint trap   (core dumped) env $var $BUILDDIR/ibus-compose $SRCDIR $@
machine # ls: cannot access '*.cache': No such file or directory
machine # [   25.581960] systemd-coredump[1283]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
machine # [   25.586941] systemd-coredump[1283]: Process 1280 (ibus-compose) of user 0 dumped core.
machine # [   25.598021] systemd[1]: systemd-coredump@7-1282-0.service: Succeeded.
machine #
machine # ** (/nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose:1289): CRITICAL **: 22:23:33.918: ibus-daemon is not running.
machine # [   25.902847] traps: ibus-compose[1289] trap int3 ip:7fc816694c75 sp:7ffd73570040 error:0 in libglib-2.0.so.0.6200.1[7fc81665b000+80000]
machine # [   25.800258] systemd[1]: Started Process Core Dump (PID 1295/UID 0).
machine # /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose-locales: line 12:  1289 Trace/breakpoint trap   (core dumped) env $var $BUILDDIR/ibus-compose $SRCDIR $@
machine # [   26.245523] systemd-coredump[1296]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
machine # [   26.249404] systemd-coredump[1296]: Process 1289 (ibus-compose) of user 0 dumped core.
machine # ls: cannot access '*.cache': No such file or directory
machine # [   26.268536] systemd[1]: systemd-coredump@8-1295-0.service: Succeeded.
machine #
machine # ** (/nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose:1306): CRITICAL **: 22:23:34.580: ibus-daemon is not running.
machine # [   26.564222] traps: ibus-compose[1306] trap int3 ip:7fb5da04fc75 sp:7ffd16aa8690 error:0 in libglib-2.0.so.0.6200.1[7fb5da016000+80000]
machine # [   26.472804] systemd[1]: Started Process Core Dump (PID 1308/UID 0).
machine # /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose-locales: line 12:  1306 Trace/breakpoint trap   (core dumped) env $var $BUILDDIR/ibus-compose $SRCDIR $@
machine # [   26.907743] systemd-coredump[1309]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
machine # [   26.912778] systemd-coredump[1309]: Process 1306 (ibus-compose) of user 0 dumped core.
machine # ls: cannot access '*.cache': No such file or directory
machine # [   26.933691] systemd[1]: systemd-coredump@9-1308-0.service: Succeeded.
machine #
machine # ** (/nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose:1319): CRITICAL **: 22:23:35.209: ibus-daemon is not running.
machine # [   27.193324] traps: ibus-compose[1319] trap int3 ip:7f96c1f49c75 sp:7ffe0f9f6620 error:0 in libglib-2.0.so.0.6200.1[7f96c1f10000+80000]
machine # [   27.106139] systemd[1]: Started Process Core Dump (PID 1321/UID 0).
machine # /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose-locales: line 12:  1319 Trace/breakpoint trap   (core dumped) env $var $BUILDDIR/ibus-compose $SRCDIR $@
machine # [   27.535096] systemd-coredump[1322]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
machine # [   27.540083] systemd-coredump[1322]: ls: cannot access '*.cache': No such file or directory
machine # Process 1319 (ibus-compose) of user 0 dumped core.
machine # [   27.553815] gnome-desktop-testing-runner[1198]: FAIL: flatpak/ibus-compose-locales.test (Child process exited with code 20)
machine # [   27.572398] systemd[1]: systemd-coredump@10-1321-0.service: Succeeded.
machine # [   27.577446] gnome-desktop-testing-runner[1198]: SUMMARY: total=13; passed=5; skipped=0; failed=8; user=0.5s; system=0.4s; maxrss=54760
machine: output: Running test: flatpak/ibus-engine-switch.test
# random seed: R02S48983ca3e31d2076482e63ac70c9e21f
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
1..4
# Start of ibus tests
# Start of engine-switch tests
Bail out! IBUS-FATAL-CRITICAL: ibus_bus_call_sync: assertion 'ibus_bus_is_connected (bus)' failed
Running test: flatpak/ibus-inputcontext-create.test
# random seed: R02S7f80edc34756d5fd348141a994fe490e
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
1..2
# Start of ibus tests
Bail out! GLib-GIO-FATAL-CRITICAL: g_dbus_connection_call_internal: assertion 'G_IS_DBUS_CONNECTION (connection)' failed
Running test: flatpak/ibus-factory.test
# random seed: R02S7fe1f2f0d5ffe2d87404ac61f3e68f97
1..1
# Start of ibus tests
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
Bail out! IBUS-FATAL-CRITICAL: ibus_factory_new: assertion 'G_IS_DBUS_CONNECTION (connection)' failed
Running test: flatpak/ibus-configservice.test
# random seed: R02S2e101f470a1410f62ca4c3cd86ad18b9
1..1
# Start of ibus tests
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
Bail out! IBUS-FATAL-CRITICAL: ibus_config_service_new: assertion 'G_IS_DBUS_CONNECTION (connection)' failed
Running test: flatpak/ibus-bus.test
# random seed: R02S918d87077088248a49c918bc08ce45cc
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
Bail out! FATAL-WARNING: Not connected to ibus-daemon
Running test: flatpak/ibus-keynames.test
# random seed: R02S4a42875614860a300a6d3d9ab8d4e9b9
1..1
# Start of ibus tests
ok 1 /ibus/keyname
# End of ibus tests
Running test: flatpak/ibus-config.test
# random seed: R02S4f113a4cfec0d4e352e3dd4c35ddfe15
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
1..2
# Start of ibus tests
Bail out! IBUS:ERROR:ibusconfig.c:333:ibus_config_new_async: assertion failed: (G_IS_DBUS_CONNECTION (connection))
Running test: flatpak/ibus-share.test
# random seed: R02S3a3bf04c1b9129e030ed902f16d42a9f
1..1
# Start of ibus tests
ok 1 /ibus/marchine-id
# End of ibus tests
Running test: flatpak/ibus-util.test
Running test: flatpak/ibus-inputcontext.test
# random seed: R02S241d4a70d94862c083712dde6767f034
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
1..2
# Start of ibus tests
Bail out! IBUS-FATAL-CRITICAL: ibus_bus_call_sync: assertion 'ibus_bus_is_connected (bus)' failed
Running test: flatpak/ibus-serializable.test
# random seed: R02Sda75e97d9062dcb3358e0f9cc46550e5
1..7
# Start of ibus tests
ok 1 /ibus/varianttypeinfo
ok 2 /ibus/attrlist
ok 3 /ibus/text
ok 4 /ibus/enginedesc
ok 5 /ibus/lookuptable
ok 6 /ibus/property
ok 7 /ibus/attachment
# End of ibus tests
Running test: flatpak/ibus-registry.test
Running test: flatpak/ibus-compose-locales.test
# Starting LANG=el_GR.UTF-8 /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/share/installed-tests/flatpak --tap
# random seed: R02S170ec158360c08b3163f0bbc36954791
1..1
# Start of ibus-compose tests
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
Bail out! FATAL-CRITICAL: ibus-daemon is not running.
# Finished LANG=el_GR.UTF-8 /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/share/installed-tests/flatpak --tap with 133
# Starting LANG=fi_FI.UTF-8 /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/share/installed-tests/flatpak --tap
# random seed: R02S3e1ec50f91dac743483da9f4248a7881
1..1
# Start of ibus-compose tests
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
Bail out! FATAL-CRITICAL: ibus-daemon is not running.
# Finished LANG=fi_FI.UTF-8 /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/share/installed-tests/flatpak --tap with 266
# Starting LANG=pt_BR.UTF-8 /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/share/installed-tests/flatpak --tap
# random seed: R02S976318110f1ac22c3e375e52e6606ab4
1..1
# Start of ibus-compose tests
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
Bail out! FATAL-CRITICAL: ibus-daemon is not running.
# Finished LANG=pt_BR.UTF-8 /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/share/installed-tests/flatpak --tap with 399
# Starting LANG=en_US.UTF-8 COMPOSE_FILE=ibus-compose.emoji /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/share/installed-tests/flatpak --tap
# random seed: R02S0b5b7437c90fd4cb2da64556dde2a91e
1..1
# Start of ibus-compose tests
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
Bail out! FATAL-CRITICAL: ibus-daemon is not running.
# Finished LANG=en_US.UTF-8 COMPOSE_FILE=ibus-compose.emoji /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/libexec/installed-tests/flatpak/ibus-compose /nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/share/installed-tests/flatpak --tap with 532
FAIL: flatpak/ibus-engine-switch.test (Child process killed by signal 5)
FAIL: flatpak/ibus-inputcontext-create.test (Child process killed by signal 5)
FAIL: flatpak/ibus-factory.test (Child process killed by signal 5)
FAIL: flatpak/ibus-configservice.test (Child process killed by signal 5)
FAIL: flatpak/ibus-bus.test (Child process killed by signal 5)
FAIL: flatpak/ibus-config.test (Child process killed by signal 6)
FAIL: flatpak/ibus-inputcontext.test (Child process killed by signal 5)
FAIL: flatpak/ibus-compose-locales.test (Child process exited with code 20)

error: command `gnome-desktop-testing-runner  -d '/nix/store/h95r0bpnf6iwqdrqadvjcvl4zkf08w9r-ibus-1.5.21-installedTests/share'` failed (exit code 2)
```

I will need to check if adding `services.xserver.desktopManager.gnome3.enable = true;` to `testConfig` fixes that but that currently requires rebuild of rustc & webkitgtk.
