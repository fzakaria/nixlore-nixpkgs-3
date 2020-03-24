From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gn: 20190403 -> 2020-03-09
Date: Tue, 24 Mar 2020 13:50:17 +0000
Message-ID: <83290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83290
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates gn to the required version for chromiumDev (the recommended
version for the stable release of Chromium isn't sufficient [0]).

[0]: The Chromium build fails during the configuration phase:
ERROR at //mojo/public/tools/bindings/mojom.gni:393:16: Undefined identifier
               "cpp_typemaps",
               ^-------------

#### Testing

I only verified it with the configuration phase of `chromium` and `chromiumDev` (which both work),e.g.:
```
./content/renderer/PRESUBMIT_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/vplvkrddlj3fia6m79x0czgnchag5mbs-python-2.7.17/bin/python"
configuring
Done. Made 11223 targets from 2053 files in 27168ms
building
ninja: Entering directory `out/Release'
[1/1378] STAMP obj/build/win/default_exe_manifest.stamp
```
**Update: I've verified additional configuration phases:**

##### v8
```
configuring
gn flags: use_custom_libcxx=false is_clang=false use_sysroot=false is_component_build=false v8_use_external_startup_data=false v8_monolithic=true is_debug=true is_official_build=false treat_warnings_as_errors=false v8_enable_i18n_support=true use_gold=false use_system_xcode=true host_toolchain="//build/toolchain/linux/unbundle:default" v8_snapshot_toolchain="//build/toolchain/linux/unbundle:default"
WARNING at the command-line "--args":1:266: Build argument has no effect.
use_custom_libcxx=false is_clang=false use_sysroot=false is_component_build=false v8_use_external_startup_data=false v8_monolithic=true is_debug=true is_official_build=false treat_warnings_as_errors=false v8_enable_i18n_support=true use_gold=false use_system_xcode=true host_toolchain="//build/toolchain/linux/unbundle:default" v8_snapshot_toolchain="//build/toolchain/linux/unbundle:default"

                                                     ^---
The variable "use_system_xcode" was set as a build argument
but never appeared in a declare_args() block in any buildfile.

To view all possible args, run "gn args --list <out_dir>"

The build continued as if that argument was unspecified.

Done. Made 145 targets from 77 files in 4901ms
```
##### qt5.qtwebengine
```
( test -e Makefile.gn_run || /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/bin/qmake -o Makefile.gn_run /build/qtwebengine-everywhere-src-5.12.7/src/core/gn_run.pro PREFIX=/nix/store/1k7zrr72cvmwwy7wcmbphifdjjybz3a2-qtwebengine-5.12.7 NIX_OUTPUT_OUT=/nix/store/1k7zrr72cvmwwy7wcmbphifdjjybz3a2-qtwebengine-5.12.7 NIX_OUTPUT_DEV=/nix/store/cgg01ghmalpc1scw2sx0jy65vr43xb7h-qtwebengine-5.12.7-dev NIX_OUTPUT_BIN=/nix/store/l9kagvcayl3yf0ybfqfzlq8cz96xrmiq-qtwebengine-5.12.7-bin NIX_OUTPUT_DOC=/nix/store/cgg01ghmalpc1scw2sx0jy65vr43xb7h-qtwebengine-5.12.7-dev/share/doc/qt-5.12.7 NIX_OUTPUT_QML=/nix/store/l9kagvcayl3yf0ybfqfzlq8cz96xrmiq-qtwebengine-5.12.7-bin/lib/qt-5.12.7/qml NIX_OUTPUT_PLUGIN=/nix/store/l9kagvcayl3yf0ybfqfzlq8cz96xrmiq-qtwebengine-5.12.7-bin/lib/qt-5.12.7/plugins CONFIG+=release ) && make -f Makefile.gn_run
Project MESSAGE: Running: /build/qtwebengine-everywhere-src-5.12.7/src/3rdparty/gn/out/Release/gn gen /build/qtwebengine-everywhere-src-5.12.7/src/core/release --script-executable=/nix/store/vplvkrddlj3fia6m79x0czgnchag5mbs-python-2.7.17/bin/python2 --args='use_qt=true is_component_build=false is_shared=true enable_message_center=false enable_mus=false enable_nacl=false enable_remoting=false enable_reporting=false enable_web_speech=false enable_widevine=true has_native_accessibility=false use_allocator_shim=false use_allocator="none" v8_use_external_startup_data=false treat_warnings_as_errors=false enable_swiftshader=false use_custom_libcxx=false use_jumbo_build=true jumbo_file_merge_limit=8 jumbo_build_excluded=["browser"] enable_basic_printing=true enable_print_preview=true enable_pdf=true enable_plugins=true enable_spellcheck=true enable_webrtc=true proprietary_codecs=true ffmpeg_branding="Chrome" enable_precompiled_headers=true is_official_build=true is_debug=false symbol_level=0 remove_webcore_debug_symbols=true remove_v8base_debug_symbols=true v8_use_snapshot=true use_kerberos=false enable_iterator_debugging=false use_cups=false use_gio=false use_gnome_keyring=false linux_use_bundled_binutils=false use_udev=true use_bundled_fontconfig=false use_sysroot=false enable_session_service=false is_cfi=false toolkit_views=false use_ozone=true ozone_auto_platforms=false ozone_platform_headless=false ozone_platform_external=true ozone_platform="qt" is_clang=false custom_toolchain="/build/qtwebengine-everywhere-src-5.12.7/src/toolchain:target" host_toolchain="/build/qtwebengine-everywhere-src-5.12.7/src/toolchain:host" host_cpu="x64" pkg_config="pkg-config" host_pkg_config="/nix/store/f6dakip9hyywfvwd23wnrh41fxl9p4yi-pkg-config-0.29.2/bin/pkg-config" use_system_zlib=true use_system_minizip=true pdfium_use_system_zlib=true use_system_libpng=true pdfium_use_system_libpng=true use_system_libjpeg=true use_system_freetype=true use_system_harfbuzz=true use_pulseaudio=false use_alsa=true ozone_platform_x11=true use_xscrnsaver=true use_system_libevent=true use_system_libwebp=true use_system_opus=true use_system_snappy=true qtwebengine_target="/build/qtwebengine-everywhere-src-5.12.7/src/core/release:QtWebEngineCore"' --root=/build/qtwebengine-everywhere-src-5.12.7/src/3rdparty/chromium
Done. Made 9697 targets from 1582 files in 21653ms
```
##### aseprite.skia
```
configuring
Done. Made 42 targets from 28 files in 121ms
building
```
#### Motivation

This fixes the build of `chromiumDev` and is possibly required for other builds too (or will be soon).
I've also added some extra notes and did a minor refactoring.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc maintainers: @stesie @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83290
base-commit: 986fbf47998f6ad70a084e702db24c11a01e5a83
