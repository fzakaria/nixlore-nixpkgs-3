From: "Ahptt" <Ahptt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Wed, 07 Dec 2022 14:10:10 +0000
Message-ID: <47932.c1341023661@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-1341023661
X-GitHub-Login: Ahptt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on debian with an nivida rtx 3080 card. Having similar issues when installing steam via nix-env

```
❯ nala list --installed | grep nvidia
firmware-nvidia-gsp 510.85.02-6 [Debian/sid non-free]
glx-alternative-nvidia 1.2.1 [Debian/sid contrib]
libegl-nvidia0 510.85.02-6 [Debian/sid non-free]
libgl1-nvidia-glvnd-glx 510.85.02-6 [Debian/sid non-free]
libgles-nvidia1 510.85.02-6 [Debian/sid non-free]
libgles-nvidia2 510.85.02-6 [Debian/sid non-free]
libglx-nvidia0 510.85.02-6 [Debian/sid non-free]
libnvidia-allocator1 510.85.02-6 [Debian/sid non-free]
libnvidia-cfg1 510.85.02-6 [Debian/sid non-free]
libnvidia-egl-gbm1 1.1.0-1 [Debian/sid contrib]
libnvidia-egl-wayland1 1:1.1.10-1 [Debian/sid main]
libnvidia-eglcore 510.85.02-6 [Debian/sid non-free]
libnvidia-encode1 510.85.02-6 [Debian/sid non-free]
libnvidia-fbc1 510.85.02-6 [Debian/sid non-free]
libnvidia-glcore 510.85.02-6 [Debian/sid non-free]
libnvidia-glvkspirv 510.85.02-6 [Debian/sid non-free]
libnvidia-ml1 510.85.02-6 [Debian/sid non-free]
libnvidia-ptxjitcompiler1 510.85.02-6 [Debian/sid non-free]
libnvidia-rtcore 510.85.02-6 [Debian/sid non-free]
nvidia-alternative 510.85.02-6 [Debian/sid non-free]
nvidia-driver 510.85.02-6 [Debian/sid non-free]
nvidia-driver-bin 510.85.02-6 [Debian/sid non-free]
nvidia-driver-libs 510.85.02-6 [Debian/sid non-free]
nvidia-egl-common 510.85.02-6 [Debian/sid non-free]
nvidia-egl-icd 510.85.02-6 [Debian/sid non-free]
nvidia-installer-cleanup 20220217+1 [Debian/sid contrib]
└── cleanup after driver installation with the nvidia-installer
nvidia-kernel-common 20220217+1 [Debian/sid contrib]
nvidia-kernel-dkms 510.85.02-6 [Debian/sid non-free]
nvidia-kernel-support 510.85.02-6 [Debian/sid non-free]
nvidia-legacy-check 510.85.02-6 [Debian/sid non-free]
nvidia-modprobe 515.48.07-1 [Debian/sid contrib]
nvidia-persistenced 510.85.02-1 [Debian/sid contrib]
nvidia-settings 510.85.02-2 [Debian/sid contrib]
nvidia-smi 510.85.02-6 [Debian/sid non-free]
nvidia-support 20220217+1 [Debian/sid contrib]
nvidia-vdpau-driver 510.85.02-6 [Debian/sid non-free]
nvidia-vulkan-common 510.85.02-6 [Debian/sid non-free]
nvidia-vulkan-icd 510.85.02-6 [Debian/sid non-free]
xserver-xorg-video-nvidia 510.85.02-6 [Debian/sid non-free]
```
Here is my steam output:
```
❯ steam
/home/ahpt/.local/share/Steam/steam.sh: line 124: VERSION_ID: unbound variable
/home/ahpt/.local/share/Steam/steam.sh: line 124: VERSION_ID: unbound variable
steam.sh[10395]: Running Steam on debian  64-bit
/home/ahpt/.local/share/Steam/steam.sh: line 124: VERSION_ID: unbound variable
steam.sh[10395]: STEAM_RUNTIME is enabled automatically
setup.sh[10475]: Steam runtime environment up-to-date!
run.sh[10487]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[10395]: Steam client's requirements are satisfied
[2022-12-07 07:02:47] Startup - updater built Dec  1 2022 22:37:35
[2022-12-07 07:02:47] Startup - Steam Client launched with: '/home/ahpt/.local/share/Steam/ubuntu12_32/steam'
Installing breakpad exception handler for appid(steam)/version(1669935987)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2022-12-07 07:02:47] Loading cached metrics from disk (/home/ahpt/.local/share/Steam/package/steam_client_metrics.bin)
[2022-12-07 07:02:47] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2022-12-07 07:02:47] Using the following download hosts for Public, Realm steamglobal
[2022-12-07 07:02:47] 1. http://media.steampowered.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
Installing breakpad exception handler for appid(steam)/version(1669935987)
[2022-12-07 07:02:47] Checking for update on startup
[2022-12-07 07:02:47] Checking for available updates...
[2022-12-07 07:02:47] Downloading manifest: http://media.steampowered.com/client/steam_client_ubuntu12
[2022-12-07 07:02:47] Manifest download: send request
Installing breakpad exception handler for appid(steam)/version(1669935987)
[2022-12-07 07:02:47] Manifest download: waiting for download to finish
[2022-12-07 07:02:47] Manifest download: finished
[2022-12-07 07:02:47] Download skipped: /client/steam_client_ubuntu12 version 1669935987, installed version 1669935987, existing pending version 0
[2022-12-07 07:02:47] Nothing to do
[2022-12-07 07:02:47] Verifying installation...
[2022-12-07 07:02:47] Performing checksum verification of executable files
[2022-12-07 07:02:48] Verification complete
Loaded SDL version 2.27.0-p7692409
XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf6c8d790
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf6c8c060
Installing breakpad exception handler for appid(steam)/version(1669935987)
steamwebhelper.sh[10536]: Runtime for steamwebhelper: defaulting to /home/ahpt/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[10536]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
glXChooseVisual failed
glXChooseVisual failedsrc/steamUI/Main.cpp (395) : Assertion Failed: Error: glXChooseVisual failed
src/steamUI/Main.cpp (395) : Assertion Failed: Error: glXChooseVisual failed
Installing breakpad exception handler for appid(steam)/version(1669935987)
assert_20221207070248_7.dmp[10563]: Uploading dump (out-of-process)
/tmp/dumps/assert_20221207070248_7.dmp
assert_20221207070248_7.dmp[10563]: Finished uploading minidump (out-of-process): success = yes
assert_20221207070248_7.dmp[10563]: response: CrashID=bp-fda0858d-14ff-4e5b-b005-257012221207
assert_20221207070248_7.dmp[10563]: file ''/tmp/dumps/assert_20221207070248_7.dmp'', upload yes: ''CrashID=bp-fda0858d-14ff-4e5b-b005-257012221207''
crash_20221207070250_8.dmp[10616]: Uploading dump (out-of-process)
/tmp/dumps/crash_20221207070250_8.dmp
/home/ahpt/.local/share/Steam/steam.sh: line 798: 10510 Segmentation fault      "$STEAMROOT/$STEAMEXEPATH" "$@"
```
