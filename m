From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: drop bundled slim lib in favor of package variant
Date: Wed, 30 Dec 2026 14:51:56 +0000
Message-ID: <600514.c8224692837@nixpkgs.nixlore.dev>
In-Reply-To: <600514@nixpkgs.nixlore.dev>
References: <600514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600514#issuecomment-8224692837
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600514`
Commit: `315027fc820b33367b6872f20005bf335a90e4a1`

---
### `x86_64-linux`

  ⏩ 6 packages marked as broken and skipped:

- htcondor
- haskellPackages.libvirt-hs
- haskellPackages.batchd-libvirt
- kip
- lokinet
- tlspool

  ❌ 2 packages failed to build:

- eigenwallet
- kdePackages.plasma-mobile

  ✅ 71 packages built:

- getdns
- hsd
- atomic-swap
- libreswan
- lua52Packages.luaunbound
- lua51Packages.luaunbound
- feather
- kdePackages.plasma-nm
- lua53Packages.luaunbound
- kraft
- luajitPackages.luaunbound
- monero-cli
- hash-slinger
- lua55Packages.luaunbound
- libvirt
- libvirt-glib
- lua54Packages.luaunbound
- libvmi
- mgmt
- openvswitch
- libvirt-dbus
- ocamlPackages.oxenstored (ocamlPackages_latest.oxenstored)
- gnome-boxes
- podman-bootc
- field-monitor
- librenms
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- xen (python314Packages.xen)
- python314Packages.libvirt-python
- collectd
- basicswap
- perlPackages.SysVirt (perl5Packages.SysVirt)
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_4_0.ruby-libvirt
- strongswan
- minikube
- python315Packages.xen
- strongswanNM
- libguestfs (python314Packages.guestfs)
- unbound
- ovn
- unbound-with-systemd
- strongswanTPM
- networkmanager-strongswan
- unbound-full
- libguestfs-with-appliance
- diffoscope
- python315Packages.libvirt-python
- strongswanTNC
- guestfs-tools
- prometheus-libvirt-exporter
- virt-top
- wownero
- virt-v2v
- virt-manager
- networkmanager-libreswan
- networkmanager-l2tp
- virt-viewer
- stubby
- appvm
- python315Packages.guestfs
- qemu_xen
- virtnbdbackup
- unboundSlimLib
- xen-guest-agent
- redwax-tool
- monero-gui
- openvswitch-dpdk
- prosody
- vagrant
- kdePackages.plasma-setup

---

eigenwallet
<pre>   Compiling sled v0.34.7
   Compiling ecdsa_fun v0.10.0
   Compiling zvariant_derive v5.10.0
   Compiling bdk_electrum v0.23.2
   Compiling cxx-build v1.0.194
   Compiling miniscript v9.2.1
   Compiling tor-circmgr v0.47.0 (https://github.com/eigenwallet/arti?branch=downgraded_rusqlite_arti_2_7_0#efc49e45)
   Compiling swap-fs v4.0.0 (/build/source/swap-fs)
   Compiling sqlx-macros v0.8.0
error: linking with `/nix/store/xpr2di452kmp3a60inpzr51drpfd9gxw-gcc-wrapper-16.2.0/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/xpr2di452kmp3a60inpzr51drpfd9gxw-gcc-wrapper-16.2.0/bin/cc&quot; &quot;-Wl,--version-script=/build/source/target/release/build/sqlx-macros/739dc54d3a576af1/out/rustc8VMfh3/list&quot; &quot;-Wl,--no-undefined-version&quot; &quot;-m64&quot; &quot;/build/source/target/release/build/sqlx-macros/739dc54d3a576af1/out/rustc8VMfh3/symbols.o&quot; &quot;&lt;8 object files omitted&gt;&quot; &quot;/build/source/target/release/build/sqlx-macros/739dc54d3a576af1/out/rustc8VMfh3/rmeta.o&quot; &quot;&lt;1 object files omitted&gt;&quot; &quot;-Wl,--as-needed&quot; &quot;-Wl,-Bstatic&quot; &quot;/build/source/target/release/build/sqlx-macros-core/69d6b5e4564b72d4/out/libsqlx_macros_core-69d6b5e4564b72d4.rlib&quot; &quot;/build/source/target/release/build/dotenvy/778dee21106f3bd6/out/libdotenvy-778dee21106f3bd6.rlib&quot; &quot;/build/source/target/release/build/hex/35702d15c260b858/out/libhex-35702d15c260b858.rlib&quot; &quot;/build/source/target/release/build/heck/2d018953546e278b/out/libheck-2d018953546e278b.rlib&quot; &quot;/build/source/target/release/build/syn/e83a545e768a2c5c/out/libsyn-e83a545e768a2c5c.rlib&quot; &quot;/build/source/target/release/build/sqlx-sqlite/4a93ff3d27830425/out/libsqlx_sqlite-4a93ff3d27830425.rlib&quot; &quot;/build/source/target/release/build/futures-executor/d41b9d5ad91c1444/out/libfutures_executor-d41b9d5ad91c1444.rlib&quot; &quot;/build/source/target/release/build/flume/1b80e6baba58cbed/out/libflume-1b80e6baba58cbed.rlib&quot; &quot;/build/source/target/release/build/spin/3f2fa7f65614493d/out/libspin-3f2fa7f65614493d.rlib&quot; &quot;/build/source/target/release/build/serde_urlencoded/f16b6ea9669dfe11/out/libserde_urlencoded-f16b6ea9669dfe11.rlib&quot; &quot;/build/source/target/release/build/ryu/bd20019f1ba3d698/out/libryu-bd20019f1ba3d698.rlib&quot; &quot;/build/source/target/release/build/futures-channel/39790d8babd2ba45/out/libfutures_channel-39790d8babd2ba45.rlib&quot; &quot;/build/source/target/release/build/futures-intrusive/94d430b8bc0c557c/out/libfutures_intrusive-94d430b8bc0c557c.rlib&quot; &quot;/build/source/target/release/build/parking_lot/47b65ebb548187e7/out/libparking_lot-47b65ebb548187e7.rlib&quot; &quot;/build/source/target/release/build/parking_lot_core/e8d3f21f7b4776e2/out/libparking_lot_core-e8d3f21f7b4776e2.rlib&quot; &quot;/build/source/target/release/build/lock_api/c47bf30013723b49/out/liblock_api-c47bf30013723b49.rlib&quot; &quot;/build/source/target/release/build/scopeguard/e8bdbe75a4e66259/out/libscopeguard-e8bdbe75a4e66259.rlib&quot; &quot;/build/source/target/release/build/libsqlite3-sys/2a59cda7fc518ab0/out/liblibsqlite3_sys-2a59cda7fc518ab0.rlib&quot; &quot;/build/source/target/release/build/atoi/cf3c7a160ca31cf6/out/libatoi-cf3c7a160ca31cf6.rlib&quot; &quot;/build/source/target/release/build/sqlx-core/7abc501e283e2bb3/out/libsqlx_core-7abc501e283e2bb3.rlib&quot; &quot;/build/source/target/release/build/thiserror/a593323652b2f3cd/out/libthiserror-a593323652b2f3cd.rlib&quot; &quot;/build/source/target/release/build/indexmap/acd95ffe1d37ad90/out/libindexmap-acd95ffe1d37ad90.rlib&quot; &quot;/build/source/target/release/build/equivalent/63ddd67adb0827bc/out/libequivalent-63ddd67adb0827bc.rlib&quot; &quot;/build/source/target/release/build/hashbrown/09b1f3ce286244ea/out/libhashbrown-09b1f3ce286244ea.rlib&quot; &quot;/build/source/target/release/build/foldhash/472c230ef8f96a52/out/libfoldhash-472c230ef8f96a52.rlib&quot; &quot;/build/source/target/release/build/sha2/abbec7480c48e28a/out/libsha2-abbec7480c48e28a.rlib&quot; &quot;/build/source/target/release/build/cpufeatures/dc756a58e1c2d177/out/libcpufeatures-dc756a58e1c2d177.rlib&quot; &quot;/build/source/target/release/build/digest/87ea95397663d111/out/libdigest-87ea95397663d111.rlib&quot; &quot;/build/source/target/release/build/block-buffer/99f5b78ec3ab274a/out/libblock_buffer-99f5b78ec3ab274a.rlib&quot; &quot;/build/source/target/release/build/crypto-common/12a4ea3d9ecce3c4/out/libcrypto_common-12a4ea3d9ecce3c4.rlib&quot; &quot;/build/source/target/release/build/generic-array/5b3445ecc048322c/out/libgeneric_array-5b3445ecc048322c.rlib&quot; &quot;/build/source/target/release/build/typenum/1e3629c25edce4a7/out/libtypenum-1e3629c25edce4a7.rlib&quot; &quot;/build/source/target/release/build/sqlformat/4e599d9dcfa33047/out/libsqlformat-4e599d9dcfa33047.rlib&quot; &quot;/build/source/target/release/build/unicode_categories/94656aa204a4cc98/out/libunicode_categories-94656aa204a4cc98.rlib&quot; &quot;/build/source/target/release/build/nom/65750c30900939fb/out/libnom-65750c30900939fb.rlib&quot; &quot;/build/source/target/release/build/tokio/ca79583782aa49f9/out/libtokio-ca79583782aa49f9.rlib&quot; &quot;/build/source/target/release/build/socket2/6b82ad8d05d33a05/out/libsocket2-6b82ad8d05d33a05.rlib&quot; &quot;/build/source/target/release/build/mio/b43dbcf100347033/out/libmio-b43dbcf100347033.rlib&quot; &quot;/build/source/target/release/build/libc/02c9caa25eee1444/out/liblibc-02c9caa25eee1444.rlib&quot; &quot;/build/source/target/release/build/bytes/62c97c9044e0fe0d/out/libbytes-62c97c9044e0fe0d.rlib&quot; &quot;/build/source/target/release/build/hashlink/2e80cfffaebf0ab2/out/libhashlink-2e80cfffaebf0ab2.rlib&quot; &quot;/build/source/target/release/build/hashbrown/baec58bb0e5b61cb/out/libhashbrown-baec58bb0e5b61cb.rlib&quot; &quot;/build/source/target/release/build/ahash/e1bd2cc8914def12/out/libahash-e1bd2cc8914def12.rlib&quot; &quot;/build/source/target/release/build/cfg-if/a76ba8ad40770d71/out/libcfg_if-a76ba8ad40770d71.rlib&quot; &quot;/build/source/target/release/build/zerocopy/189aba4aea6a85bd/out/libzerocopy-189aba4aea6a85bd.rlib&quot; &quot;/build/source/target/release/build/allocator-api2/11b4ab647a1825a0/out/liballocator_api2-11b4ab647a1825a0.rlib&quot; &quot;/build/source/target/release/build/chrono/c0ef4f9a4120299e/out/libchrono-c0ef4f9a4120299e.rlib&quot; &quot;/build/source/target/release/build/iana-time-zone/15abff6390059f5e/out/libiana_time_zone-15abff6390059f5e.rlib&quot; &quot;/build/source/target/release/build/num-traits/9d42baa98fe7c813/out/libnum_traits-9d42baa98fe7c813.rlib&quot; &quot;/build/source/target/release/build/serde_json/471c69874ed38cb3/out/libserde_json-471c69874ed38cb3.rlib&quot; &quot;/build/source/target/release/build/itoa/b20ce68946a4d90d/out/libitoa-b20ce68946a4d90d.rlib&quot; &quot;/build/source/target/release/build/zmij/f171059cdf86d6c7/out/libzmij-f171059cdf86d6c7.rlib&quot; &quot;/build/source/target/release/build/url/23025db1c6fda7e2/out/liburl-23025db1c6fda7e2.rlib&quot; &quot;/build/source/target/release/build/idna/a81067e4f18f23ef/out/libidna-a81067e4f18f23ef.rlib&quot; &quot;/build/source/target/release/build/utf8_iter/11b0a4d09e92b861/out/libutf8_iter-11b0a4d09e92b861.rlib&quot; &quot;/build/source/target/release/build/idna_adapter/b41dfe6731632230/out/libidna_adapter-b41dfe6731632230.rlib&quot; &quot;/build/source/target/release/build/icu_properties/0b428156bbe3ced2/out/libicu_properties-0b428156bbe3ced2.rlib&quot; &quot;/build/source/target/release/build/icu_properties_data/035bd22599692bf6/out/libicu_properties_data-035bd22599692bf6.rlib&quot; &quot;/build/source/target/release/build/icu_normalizer/a065dcc3a2281cf6/out/libicu_normalizer-a065dcc3a2281cf6.rlib&quot; &quot;/build/source/target/release/build/smallvec/ecc44cbe394923e7/out/libsmallvec-ecc44cbe394923e7.rlib&quot; &quot;/build/source/target/release/build/icu_normalizer_data/8182af0b8192137a/out/libicu_normalizer_data-8182af0b8192137a.rlib&quot; &quot;/build/source/target/release/build/icu_collections/fb7a6750e1d29420/out/libicu_collections-fb7a6750e1d29420.rlib&quot; &quot;/build/source/target/release/build/potential_utf/4de04c85b68944fd/out/libpotential_utf-4de04c85b68944fd.rlib&quot; &quot;/build/source/target/release/build/icu_provider/36566177250be160/out/libicu_provider-36566177250be160.rlib&quot; &quot;/build/source/target/release/build/icu_locale_core/58b4c939627d4a93/out/libicu_locale_core-58b4c939627d4a93.rlib&quot; &quot;/build/source/target/release/build/tinystr/52f3dd5c4229fb57/out/libtinystr-52f3dd5c4229fb57.rlib&quot; &quot;/build/source/target/release/build/litemap/fac77cd3f32decf1/out/liblitemap-fac77cd3f32decf1.rlib&quot; &quot;/build/source/target/release/build/writeable/103c1ffbe8027c05/out/libwriteable-103c1ffbe8027c05.rlib&quot; &quot;/build/source/target/release/build/zerovec/77f44b53ef2a542e/out/libzerovec-77f44b53ef2a542e.rlib&quot; &quot;/build/source/target/release/build/zerotrie/dcd3d906b0199d5d/out/libzerotrie-dcd3d906b0199d5d.rlib&quot; &quot;/build/source/target/release/build/yoke/535c4b9f5136feef/out/libyoke-535c4b9f5136feef.rlib&quot; &quot;/build/source/target/release/build/stable_deref_trait/5123e9069214ca60/out/libstable_deref_trait-5123e9069214ca60.rlib&quot; &quot;/build/source/target/release/build/zerofrom/f3abfed94362d5f1/out/libzerofrom-f3abfed94362d5f1.rlib&quot; &quot;/build/source/target/release/build/form_urlencoded/127c4e3646bacfcc/out/libform_urlencoded-127c4e3646bacfcc.rlib&quot; &quot;/build/source/target/release/build/percent-encoding/b82d115e0f39aaa6/out/libpercent_encoding-b82d115e0f39aaa6.rlib&quot; &quot;/build/source/target/release/build/tracing/cde7f2143dcab794/out/libtracing-cde7f2143dcab794.rlib&quot; &quot;/build/source/target/release/build/log/eda3e38ce7a68ad1/out/liblog-eda3e38ce7a68ad1.rlib&quot; &quot;/build/source/target/release/build/tracing-core/d2fd8f6f6fb9e9e9/out/libtracing_core-d2fd8f6f6fb9e9e9.rlib&quot; &quot;/build/source/target/release/build/crossbeam-queue/0b799eaf4d7039b3/out/libcrossbeam_queue-0b799eaf4d7039b3.rlib&quot; &quot;/build/source/target/release/build/crossbeam-utils/36fa795a91339b0f/out/libcrossbeam_utils-36fa795a91339b0f.rlib&quot; &quot;/build/source/target/release/build/either/a218ec516bf92f32/out/libeither-a218ec516bf92f32.rlib&quot; &quot;/build/source/target/release/build/serde/6aaf687231f4b6e1/out/libserde-6aaf687231f4b6e1.rlib&quot; &quot;/build/source/target/release/build/serde_core/b0f46cad687626fd/out/libserde_core-b0f46cad687626fd.rlib&quot; &quot;/build/source/target/release/build/event-listener/d2fc06aa1376eef1/out/libevent_listener-d2fc06aa1376eef1.rlib&quot; &quot;/build/source/target/release/build/parking/636897da3868af7a/out/libparking-636897da3868af7a.rlib&quot; &quot;/build/source/target/release/build/futures-util/76c30e3142526e30/out/libfutures_util-76c30e3142526e30.rlib&quot; &quot;/build/source/target/release/build/memchr/6c3664bfaa9d6379/out/libmemchr-6c3664bfaa9d6379.rlib&quot; &quot;/build/source/target/release/build/futures-io/b020aaaf1c903848/out/libfutures_io-b020aaaf1c903848.rlib&quot; &quot;/build/source/target/release/build/slab/38471c4d06886a9b/out/libslab-38471c4d06886a9b.rlib&quot; &quot;/build/source/target/release/build/pin-project-lite/09cdfc940850eb3d/out/libpin_project_lite-09cdfc940850eb3d.rlib&quot; &quot;/build/source/target/release/build/futures-sink/c5f7ff7a32b8a214/out/libfutures_sink-c5f7ff7a32b8a214.rlib&quot; &quot;/build/source/target/release/build/futures-task/aefc3bca9c9158c1/out/libfutures_task-aefc3bca9c9158c1.rlib&quot; &quot;/build/source/target/release/build/futures-core/66193d94ad7816cc/out/libfutures_core-66193d94ad7816cc.rlib&quot; &quot;/build/source/target/release/build/once_cell/e7642d39bf028e7d/out/libonce_cell-e7642d39bf028e7d.rlib&quot; &quot;/build/source/target/release/build/quote/aac62cf01b70c8e3/out/libquote-aac62cf01b70c8e3.rlib&quot; &quot;/build/source/target/release/build/proc-macro2/cfe49785e0b03971/out/libproc_macro2-cfe49785e0b03971.rlib&quot; &quot;/build/source/target/release/build/unicode-ident/fa698587a607fad6/out/libunicode_ident-fa698587a607fad6.rlib&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libproc_macro-*,librustc_literal_escaper-*,libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib&quot; &quot;-Wl,-Bdynamic&quot; &quot;-lsqlite3&quot; &quot;-lgcc_s&quot; &quot;-lutil&quot; &quot;-lrt&quot; &quot;-lpthread&quot; &quot;-lm&quot; &quot;-ldl&quot; &quot;-lc&quot; &quot;-L&quot; &quot;/build/source/target/release/build/sqlx-macros/739dc54d3a576af1/out/rustc8VMfh3/raw-dylibs&quot; &quot;-Wl,--eh-frame-hdr&quot; &quot;-Wl,-z,noexecstack&quot; &quot;-L&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib&quot; &quot;-o&quot; &quot;/build/source/target/release/build/sqlx-macros/739dc54d3a576af1/out/libsqlx_macros-739dc54d3a576af1.so&quot; &quot;-Wl,--gc-sections&quot; &quot;-shared&quot; &quot;-Wl,-z,relro,-z,now&quot; &quot;-nodefaultlibs&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/xrv9zpswl93aknm0pyv1aq1qf1sxcjkg-binutils-2.46.1/bin/ld.bfd: cannot find -lsqlite3: No such file or directory
          collect2: error: ld returned 1 exit status

error: could not compile `sqlx-macros` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>

kdePackages.plasma-mobile
<pre>      You can qualify the access with its id to avoid this warning.

Suggested change:
-                        + (KScreenOSDUtil.outputs &gt; 1 ? &quot;true&quot; : (component.initialConvergenceMode ? &quot;TRUE&quot; : &quot;FALSE&quot;)));
                                                                   ^^^^^^^^^^
Warning: /nix/store/bzrl65zsz5fms95yf981kjfvq1dvx0wd-plasma-mobile-6.8.4/lib/qt-6/qml/org/kde/plasma/private/mobileshell/KScreenOSDProvider.qml:28:61: Unqualified access [unqualified]
            ShellSettings.Settings.convergenceModeEnabled = KScreenOSDUtil.outputs &gt; 1 ? true : initialConvergenceMode;
                                                            ^^^^^^^^^^^^^^
Warning: /nix/store/bzrl65zsz5fms95yf981kjfvq1dvx0wd-plasma-mobile-6.8.4/lib/qt-6/qml/org/kde/plasma/private/mobileshell/KScreenOSDProvider.qml:28:97: Unqualified access [unqualified]
            ShellSettings.Settings.convergenceModeEnabled = KScreenOSDUtil.outputs &gt; 1 ? true : initialConvergenceMode;
                                                                                                ^^^^^^^^^^^^^^^^^^^^^^
Info: initialConvergenceMode is a member of a parent element.
      You can qualify the access with its id to avoid this warning.

Suggested change:
            ShellSettings.Settings.convergenceModeEnabled = KScreenOSDUtil.outputs &gt; 1 ? true : component.initialConvergenceMode;
                                                                                                ^^^^^^^^^^
Warning: /nix/store/bzrl65zsz5fms95yf981kjfvq1dvx0wd-plasma-mobile-6.8.4/lib/qt-6/qml/org/kde/plasma/private/mobileshell/KScreenOSDProvider.qml:33:13: Unqualified access [unqualified]
        if (KScreenOSDUtil.outputs &lt; 2) {
            ^^^^^^^^^^^^^^</pre>
