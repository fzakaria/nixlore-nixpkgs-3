From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VBox fails on 17.03 stable
Date: Sat, 08 Apr 2017 19:27:19 +0000
Message-ID: <24751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24751
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I got
```
    virtualisation.virtualbox.host.enable = true;
    boot.kernelPackages = pkgs.linuxPackages // {
        virtualbox = pkgs.linuxPackages.virtualbox.override {
            enableExtensionPack = true;
            pulseSupport = true;
        };
    };
    nixpkgs.config.virtualbox.enableExtensionPack = true;
```
in my configuration nix and it it fails to build:
```
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/selector/graphics/details/UIGDetailsItem.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/selector/graphics/details/UIGDetailsGroup.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/selector/graphics/details/UIGDetailsSet.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/selector/graphics/details/UIGDetailsElement.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/selector/graphics/details/UIGDetailsElements.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/selector/graphics/details/UIGMachinePreview.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/selector/VBoxSnapshotsWgt.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/UISettingsDefs.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/UISettingsDialog.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/UISettingsDialogSpecific.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/UISettingsPage.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/UISettingsSerializer.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/VBoxSettingsSelector.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/global/UIGlobalSettingsExtension.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/global/UIGlobalSettingsGeneral.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/global/UIGlobalSettingsInput.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/global/UIGlobalSettingsLanguage.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/global/UIGlobalSettingsDisplay.cpp
kBuild: Compiling VirtualBox - /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/global/UIGlobalSettingsNetwork.cpp
/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/global/UIGlobalSettingsNetwork.cpp: In member function 'void UIGlobalSettingsNetwork::saveCacheItemNetworkNAT(const UIDataSettingsGlobalNetworkNAT&)':
/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/global/UIGlobalSettingsNetwork.cpp:1042:1: internal compiler error: Segmentation fault
 }
 ^
Please submit a full bug report,
with preprocessed source if appropriate.
See <http://gcc.gnu.org/bugs.html> for instructions.
kmk: *** [/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/out/linux.amd64/release/obj/VirtualBox/src/settings/global/UIGlobalSettingsNetwork.o] Error 1
The failing command:
@g++ -c -O2 -fPIC -g -pipe -Wall -Wextra -Wno-missing-field-initializers -Wno-trigraphs -fdiagnostics-show-option -Wno-unused-parameter -Wlogical-op -Wno-variadic-macros -frtti -fno-exceptions -Wno-long-long -fshort-wchar -fno-strict-aliasing -fvisibility=hidden -DVBOX_HAVE_VISIBILITY_HIDDEN -DRT_USE_VISIBILITY_DEFAULT -fvisibility-inlines-hidden  -std=c++11   -fPIC -Wno-switch -pthread -m64 -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/converter -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/extensions -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/extensions/graphics -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/extradata -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/globals -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/medium -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/objects -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/platform -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/platform/darwin -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/platform/win -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/platform/x11 -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/runtime -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/runtime/fullscreen -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/runtime/normal -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/runtime/scale -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/runtime/seamless -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/runtime/information -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/selector -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/selector/graphics/chooser -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/selector/graphics/details -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/global -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/machine -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/widgets -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/widgets/graphics -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/wizards -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/wizards/newvm -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/wizards/newvd -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/wizards/clonevm -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/wizards/clonevd -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/wizards/exportappliance -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/wizards/importappliance -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/wizards/firstrun -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/net -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/out/linux.amd64/release/obj/VirtualBox/include -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/out/linux.amd64/release/bin/sdk/bindings/xpcom/include -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/out/linux.amd64/release/bin/sdk/bindings/xpcom/include/xpcom -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/out/linux.amd64/release/bin/sdk/bindings/xpcom/include/string -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/out/linux.amd64/release/bin/sdk/bindings/xpcom/include/xpcom -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/out/linux.amd64/release/bin/sdk/bindings/xpcom/include/nsprpub -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/out/linux.amd64/release/bin/sdk/bindings/xpcom/include/ipcd -I/nix/store/8kdw8as1arxfzciidl2gi5g2rjp3q3n8-qtbase-5.6.2-dev/include/QtCore -I/nix/store/8kdw8as1arxfzciidl2gi5g2rjp3q3n8-qtbase-5.6.2-dev/include/QtGui -I/nix/store/8kdw8as1arxfzciidl2gi5g2rjp3q3n8-qtbase-5.6.2-dev/include/QtWidgets -I/nix/store/8kdw8as1arxfzciidl2gi5g2rjp3q3n8-qtbase-5.6.2-dev/include/QtPrintSupport -I/nix/store/8kdw8as1arxfzciidl2gi5g2rjp3q3n8-qtbase-5.6.2-dev/include/QtOpenGL -I/nix/store/8kdw8as1arxfzciidl2gi5g2rjp3q3n8-qtbase-5.6.2-dev/include -I/nix/store/n4s49g8mrvxjsfmgq7hs6igda10fzl8s-qtx11extras-5.6.2-dev/include/QtX11Extras -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/out/linux.amd64/release/obj/VirtualBox/qtmoc -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/out/linux.amd64/release/obj/VirtualBox/qtuic -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/include -I/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/out/linux.amd64/release -DVBOX -DVBOX_OSE -DVBOX_WITH_64_BITS_GUESTS -DVBOX_WITH_REM -DVBOX_WITH_RAW_MODE -DRT_OS_LINUX -D_FILE_OFFSET_BITS=64 -DRT_ARCH_AMD64 -D__AMD64__ -DVBOX_WITH_DEBUGGER -DVBOX_WITH_HARDENING -DRTPATH_APP_PRIVATE=\"/nix/store/z8izrcplrqshw91mbxmjyl7jkrx6bxdv-virtualbox-5.1.18/share/virtualbox\" -DRTPATH_APP_PRIVATE_ARCH=\"/nix/store/z8izrcplrqshw91mbxmjyl7jkrx6bxdv-virtualbox-5.1.18/libexec/virtualbox\" -DRTPATH_APP_PRIVATE_ARCH_TOP=\"/nix/store/z8izrcplrqshw91mbxmjyl7jkrx6bxdv-virtualbox-5.1.18/share/virtualbox\" -DRTPATH_SHARED_LIBS=\"/nix/store/z8izrcplrqshw91mbxmjyl7jkrx6bxdv-virtualbox-5.1.18/libexec/virtualbox\" -DRTPATH_APP_DOCS=\"/nix/store/z8izrcplrqshw91mbxmjyl7jkrx6bxdv-virtualbox-5.1.18/doc\" -DPIC -DIN_RING3 -DQT_NO_DEBUG -DQT_THREAD_SUPPORT -DQT_SHARED -DHAVE_CONFIG_H -DHC_ARCH_BITS=64 -DGC_ARCH_BITS=64 -DVBOX_WITH_XPCOM -DVBOX_WITH_XPCOM_NAMESPACE_CLEANUP -DPIC -DVBOX_WITH_AUDIO_OSS -DVBOX_WITH_AUDIO_ALSA -DVBOX_WITH_AUDIO_PULSE -DVBOX_WITH_E1000 -DVBOX_WITH_NETFLT -DVBOX_WITH_VDE -DVBOX_WITH_UDPTUNNEL -DVBOX_WITH_EXTPACK -DVBOX_WITH_EHCI -DVBOXR3_HARDENED_DLL -DVBOX_WITH_DRAG_AND_DROP -DVBOX_WITH_DRAG_AND_DROP_GH -DVBOX_WITH_CRHGSMI -DVBOX_WITH_VIRTIO -DVBOX_WITH_WDDM -DVBOX_WITH_CROGL -DVBOX_WITH_RAW_MODE -DVBOX_WITH_DEBUGGER_GUI -DVBOX_WITH_VIDEOHWACCEL -DVBOX_GUI_USE_QGL -DVBOX_GUI_WITH_NETWORK_MANAGER -DQT_CORE_LIB -DQT_GUI_LIB -DQT_WIDGETS_LIB -DQT_PRINTSUPPORT_LIB -DQT_OPENGL_LIB -D_REENTRANT -DVBOX_WITH_MASKED_SEAMLESS -DVBOX_WITH_TRANSLUCENT_SEAMLESS -DVBOX_WS_X11 -Wp,-MD,/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/out/linux.amd64/release/obj/VirtualBox/src/settings/global/UIGlobalSettingsNetwork.o.dep -Wp,-MT,/tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/out/linux.amd64/release/obj/VirtualBox/src/settings/global/UIGlobalSettingsNetwork.o -Wp,-MP -o /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/out/linux.amd64/release/obj/VirtualBox/src/settings/global/UIGlobalSettingsNetwork.o /tmp/nix-build-virtualbox-5.1.18.drv-0/VirtualBox-5.1.18/src/VBox/Frontends/VirtualBox/src/settings/global/UIGlobalSettingsNetwork.cpp
builder for ‘/nix/store/glmpa91ir6vbngpkl9yq7pgn5438hqbi-virtualbox-5.1.18.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/715havkl8ar315i15r22lcs9nm8rzsza-nixos-system-subi-17.03.904.645137cdc9.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/715havkl8ar315i15r22lcs9nm8rzsza-nixos-system-subi-17.03.904.645137cdc9.drv’ failed
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

17.03.904.645137cdc9 (Gorilla)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.8

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"17.03.904.645137cdc9"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24751
