From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox headless fails to build in unstable
Date: Thu, 30 Nov 2017 12:26:18 +0000
Message-ID: <32199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32199
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
virtualbox in headless mode currently doesn't compile on nixpkgs-unstable.

### Steps to reproduce
```
virtualisation.virtualbox.host.enable = true;
virtualisation.virtualbox.host.headless = true;
kernelPackages = pkgs.linuxPackages_4_14; # not sure if relevant
```

#### Build log:
```
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/DevE1000.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/DevE1000Phy.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/DevEEPROM.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/VirtIO/Virtio.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/DevVirtioNet.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/DrvUDPTunnel.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/DrvVDE.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/VDEPlug.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/DrvNetShaper.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Storage/DevAHCI.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Storage/DevBusLogic.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Storage/VBoxSCSI.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Storage/DevLsiLogicSCSI.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Storage/DrvSCSI.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Storage/DrvDiskIntegrity.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Storage/DrvRamDisk.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/EFI/DevEFI.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/DevIchAc97.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/DevSB16.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/DevHDA.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/DevHDACommon.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/HDACodec.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/HDAStream.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/HDAStreamChannel.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/HDAStreamMap.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/HDAStreamPeriod.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/AudioMixBuffer.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/AudioMixer.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/DrvAudio.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/DrvAudioCommon.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/DrvHostNullAudio.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/DrvHostDebugAudio.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/DrvHostOSSAudio.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/DrvHostALSAAudio.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/alsa_stubs.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/DrvHostPulseAudio.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Audio/pulse_stubs.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/DrvNAT.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/bootp.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/debug.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/ip_icmp.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/ip_input.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/ip_output.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/misc.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/sbuf.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/slirp.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/slirp_dns.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/socket.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/tcp_input.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/tcp_output.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/tcp_subr.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/tcp_timer.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/udp.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/hostres.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/dnsproxy/hash.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/tftp.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/dnsproxy/dnsproxy.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/resolv_conf_parser.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/libalias/alias.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/libalias/alias_db.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/libalias/alias_mod.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/libalias/alias_proxy.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/libalias/alias_ftp.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/libalias/alias_nbt.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/libalias/alias_util.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/bsd/kern/kern_mbuf.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/bsd/kern/uipc_mbuf.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/bsd/kern/uipc_mbuf2.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/slirp/bsd/amd64/in_cksum.c
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Storage/DrvHostBase-linux.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/USB/USBProxyDevice.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/USB/linux/USBProxyDevice-linux.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Network/DrvTAP.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Parallel/DrvHostParallel.cpp
kBuild: Compiling VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/Devices/Serial/DrvHostSerial.cpp
kBuild: Generating VBoxDD - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/out/linux.amd64/release/obj/VBoxDD/dtrace/VBoxDD-dtrace-object-format.o
VBoxTpG: warning: Please avoid using the type 'unsigned int' for probe arguments!
VBoxTpG: warning: Please avoid using the type 'unsigned int' for probe arguments!
VBoxTpG: warning: Please avoid using the type 'unsigned int' for probe arguments!
VBoxTpG: warning: Please avoid using the type 'unsigned int' for probe arguments!
VBoxTpG: warning: Please avoid using the type 'unsigned int' for probe arguments!
kBuild: Linking VBoxDD
kBuild: Installing VBoxDD => /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/out/linux.amd64/release/bin/VBoxDD.so
kBuild: Compiling VBoxAuth - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/auth/pam/VBoxAuthPAM.c
kBuild: Linking VBoxAuth
kBuild: Installing VBoxAuth => /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/out/linux.amd64/release/bin/VBoxAuth.so
kBuild: Compiling VBoxAuthSimple - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/auth/simple/VBoxAuthSimple.cpp
kBuild: Linking VBoxAuthSimple
kBuild: Installing VBoxAuthSimple => /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/out/linux.amd64/release/bin/VBoxAuthSimple.so
kBuild: Compiling VBoxSharedFolders - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedFolders/service.cpp
kBuild: Compiling VBoxSharedFolders - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedFolders/shflhandle.cpp
kBuild: Compiling VBoxSharedFolders - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedFolders/vbsf.cpp
kBuild: Compiling VBoxSharedFolders - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedFolders/vbsfpath.cpp
kBuild: Compiling VBoxSharedFolders - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedFolders/vbsfpathabs.cpp
kBuild: Compiling VBoxSharedFolders - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedFolders/mappings.cpp
kBuild: Linking VBoxSharedFolders
kBuild: Installing VBoxSharedFolders => /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/out/linux.amd64/release/bin/VBoxSharedFolders.so
kBuild: Compiling VBoxSharedClipboard - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/service.cpp
kBuild: Compiling VBoxSharedClipboard - /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:58:29: error: macro "NOREF" passed 2 arguments, but takes just 1
     NOREF(pClient, fHeadless);
                             ^
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:94:30: error: macro "NOREF" passed 2 arguments, but takes just 1
     NOREF(pClient, u32Formats);
                              ^
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:110:37: error: macro "NOREF" passed 4 arguments, but takes just 1
     NOREF(pClient, u32Format, pv, cb);
                                     ^
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:128:37: error: macro "NOREF" passed 4 arguments, but takes just 1
     NOREF(pClient, pv, cb, u32Format);
                                     ^
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp: In function 'int vboxClipboardConnect(VBOXCLIPBOARDCLIENTDATA*, bool)':
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:58:5: error: 'NOREF' was not declared in this scope
     NOREF(pClient, fHeadless);
     ^~~~~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:55:52: warning: unused parameter 'pClient' [-Wunused-parameter]
 int vboxClipboardConnect (VBOXCLIPBOARDCLIENTDATA *pClient,
                                                    ^~~~~~~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:56:32: warning: unused parameter 'fHeadless' [-Wunused-parameter]
                           bool fHeadless)
                                ^~~~~~~~~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp: In function 'void vboxClipboardFormatAnnounce(VBOXCLIPBOARDCLIENTDATA*, uint32_t)':
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:94:5: error: 'NOREF' was not declared in this scope
     NOREF(pClient, u32Formats);
     ^~~~~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:91:60: warning: unused parameter 'pClient' [-Wunused-parameter]
 void vboxClipboardFormatAnnounce (VBOXCLIPBOARDCLIENTDATA *pClient,
                                                            ^~~~~~~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:92:44: warning: unused parameter 'u32Formats' [-Wunused-parameter]
                                   uint32_t u32Formats)
                                            ^~~~~~~~~~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp: In function 'int vboxClipboardReadData(VBOXCLIPBOARDCLIENTDATA*, uint32_t, void*, uint32_t, uint32_t*)':
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:110:5: error: 'NOREF' was not declared in this scope
     NOREF(pClient, u32Format, pv, cb);
     ^~~~~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:107:53: warning: unused parameter 'pClient' [-Wunused-parameter]
 int vboxClipboardReadData (VBOXCLIPBOARDCLIENTDATA *pClient, uint32_t u32Format,
                                                     ^~~~~~~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:107:71: warning: unused parameter 'u32Format' [-Wunused-parameter]
 int vboxClipboardReadData (VBOXCLIPBOARDCLIENTDATA *pClient, uint32_t u32Format,
                                                                       ^~~~~~~~~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:108:34: warning: unused parameter 'pv' [-Wunused-parameter]
                            void *pv, uint32_t cb, uint32_t *pcbActual)
                                  ^~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:108:47: warning: unused parameter 'cb' [-Wunused-parameter]
                            void *pv, uint32_t cb, uint32_t *pcbActual)
                                               ^~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp: In function 'void vboxClipboardWriteData(VBOXCLIPBOARDCLIENTDATA*, void*, uint32_t, uint32_t)':
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:128:5: error: 'NOREF' was not declared in this scope
     NOREF(pClient, pv, cb, u32Format);
     ^~~~~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:125:55: warning: unused parameter 'pClient' [-Wunused-parameter]
 void vboxClipboardWriteData (VBOXCLIPBOARDCLIENTDATA *pClient, void *pv,
                                                       ^~~~~~~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:125:70: warning: unused parameter 'pv' [-Wunused-parameter]
 void vboxClipboardWriteData (VBOXCLIPBOARDCLIENTDATA *pClient, void *pv,
                                                                      ^~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:126:39: warning: unused parameter 'cb' [-Wunused-parameter]
                              uint32_t cb, uint32_t u32Format)
                                       ^~
/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp:126:52: warning: unused parameter 'u32Format' [-Wunused-parameter]
                              uint32_t cb, uint32_t u32Format)
                                                    ^~~~~~~~~
kmk: *** [/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/out/linux.amd64/release/obj/VBoxSharedClipboard/x11-stub.o] Error 1
The failing command:
@g++ -c -O2 -g -pipe -pedantic -Wshadow -Wall -Wextra -Wno-missing-field-initializers -Wno-unused -Wno-trigraphs -fdiagnostics-show-option -Wno-unused-parameter     -Wlogical-op   -Wno-variadic-macros -Wno-long-long -Wunused-variable -Wunused-function -Wunused-label -Wunused-parameter  -Wno-overloaded-virtual -Wno-variadic-macros -O2 -mtune=generic -fno-omit-frame-pointer -fno-strict-aliasing -fvisibility=hidden -DVBOX_HAVE_VISIBILITY_HIDDEN -DRT_USE_VISIBILITY_DEFAULT -fvisibility-inlines-hidden   -fPIC -m64 -I/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/out/linux.amd64/release/obj/VBoxSharedClipboard/dtrace -I/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/include -I/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/out/linux.amd64/release -DVBOX -DVBOX_OSE -DVBOX_WITH_64_BITS_GUESTS -DVBOX_WITH_REM -DVBOX_WITH_RAW_MODE -DRT_OS_LINUX -D_FILE_OFFSET_BITS=64 -DRT_ARCH_AMD64 -D__AMD64__ -DVBOX_WITH_DEBUGGER -DVBOX_WITH_HARDENING -DRTPATH_APP_PRIVATE=\"/nix/store/fqjnpbzq25ffpkpk6hsl3x19ydin2pp1-virtualbox-5.2.2/share/virtualbox\" -DRTPATH_APP_PRIVATE_ARCH=\"/nix/store/fqjnpbzq25ffpkpk6hsl3x19ydin2pp1-virtualbox-5.2.2/libexec/virtualbox\" -DRTPATH_APP_PRIVATE_ARCH_TOP=\"/nix/store/fqjnpbzq25ffpkpk6hsl3x19ydin2pp1-virtualbox-5.2.2/share/virtualbox\" -DRTPATH_SHARED_LIBS=\"/nix/store/fqjnpbzq25ffpkpk6hsl3x19ydin2pp1-virtualbox-5.2.2/libexec/virtualbox\" -DRTPATH_APP_DOCS=\"/nix/store/fqjnpbzq25ffpkpk6hsl3x19ydin2pp1-virtualbox-5.2.2/doc\" -DIN_RING3 -DHC_ARCH_BITS=64 -DGC_ARCH_BITS=64 -DVBOX_WITH_DTRACE -DVBOX_WITH_DTRACE_R3 -DPIC -DVBOX_WITH_HGCM -Wp,-MD,/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/out/linux.amd64/release/obj/VBoxSharedClipboard/x11-stub.o.dep -Wp,-MT,/tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/out/linux.amd64/release/obj/VBoxSharedClipboard/x11-stub.o -Wp,-MP -o /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/out/linux.amd64/release/obj/VBoxSharedClipboard/x11-stub.o /tmp/nix-build-virtualbox-5.2.2.drv-0/VirtualBox-5.2.2/src/VBox/HostServices/SharedClipboard/x11-stub.cpp
builder for ‘/nix/store/wa97h39hpd42cxq6zxwjnnyrf92g108y-virtualbox-5.2.2.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/hc4il1axhx6vl90v84lvbj8z302q4ima-nixos-system-tp.flokli.de-18.03.git.2e55aec.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/hc4il1axhx6vl90v84lvbj8z302q4ima-nixos-system-tp.flokli.de-18.03.git.2e55aec.drv’ failed
```

## Technical details

results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.2, NixOS, 18.03.git.2e55aec (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre121670.4cbbecc85db"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32199
