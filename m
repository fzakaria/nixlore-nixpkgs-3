From: "uzaircs" <uzaircs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Sat, 12 Oct 2024 04:43:07 +0000
Message-ID: <36392.c2408382592@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-2408382592
X-GitHub-Login: uzaircs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue which I resolved.

Here is journal logs when it was failing to wakeup
```Oct 12 14:38:05 dev kernel: PM: suspend exit
Oct 12 14:38:05 dev systemd[1]: systemd-suspend.service: Deactivated successfully.
Oct 12 14:38:05 dev systemd[1]: Finished systemd-suspend.service - System Suspend.
Oct 12 14:38:05 dev systemd[1]: Reached target suspend.target - Suspend.
Oct 12 14:38:05 dev systemd-logind[1220]: Operation 'suspend' finished.
Oct 12 14:38:05 dev systemd[1]: Starting nvidia-resume.service - NVIDIA system resume actions...
Oct 12 14:38:05 dev systemd[1]: Stopped target suspend.target - Suspend.
Oct 12 14:38:05 dev suspend[8750]: nvidia-resume.service
Oct 12 14:38:05 dev logger[8750]: <13>Oct 12 14:38:05 suspend: nvidia-resume.service
Oct 12 14:38:06 dev systemd[1]: nvidia-resume.service: Deactivated successfully.
Oct 12 14:38:06 dev systemd[1]: Finished nvidia-resume.service - NVIDIA system resume actions.
Oct 12 14:38:07 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:38:10 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:38:13 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to write source OUI
Oct 12 14:38:19 dev kernel: i915 0000:00:02.0: [drm] *ERROR* [CONNECTOR:236:eDP-1][ENCODER:235:DDI A/PHY A][DPRX] Failed to enable link training
Oct 12 14:38:24 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:38:27 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (==) Automatically adding GPU devices
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (==) Automatically binding GPU devices
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (II) xfree86: Adding drm device (/dev/dri/card0)
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (II) Platform probe for /sys/devices/pci0000:00/0000:00:01.0/0000:01:00.0/drm/card0
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (II) xfree86: Adding drm device (/dev/dri/card1)
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (II) Platform probe for /sys/devices/pci0000:00/0000:00:02.0/drm/card1
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (**) OutputClass "nvidia" ModulePath extended to "/usr/lib/x86_64-linux-gnu/nvidia/xorg,/usr/lib/xorg/modules"
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (II) Applying OutputClass "nvidia" to /dev/dri/card0
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]:         loading driver: nvidia
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (==) Matched nvidia as autoconfigured driver 0
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (II) LoadModule: "nvidia"
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (II) Loading /usr/lib/x86_64-linux-gnu/nvidia/xorg/nvidia_drv.so
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (II) Module nvidia: vendor="NVIDIA Corporation"
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA dlloader X Driver  550.107.02  Wed Jul 24 23:27:47 UTC 2024
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (II) NOUVEAU driver for NVIDIA chipset families :
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (II) modeset(0): Creating default Display subsection in Screen section
Oct 12 14:38:30 dev /usr/libexec/gdm-x-session[9045]: (II) modeset(0): glamor X acceleration enabled on Mesa Intel(R) Graphics (ADL GT2)
Oct 12 14:38:32 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:38:34 dev kernel: i915 0000:00:02.0: [drm] [transcoder A] PSR aux error
Oct 12 14:38:34 dev kernel: i915 0000:00:02.0: [drm] [transcoder A] PSR aux error
Oct 12 14:38:34 dev kernel: i915 0000:00:02.0: [drm] *ERROR* AUX A/DDI A/PHY A: did not complete or timeout within 10ms (status 0xac00027f)
Oct 12 14:38:37 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:38:42 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) modeset(0): Digital Display Input
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) modeset(0): Digital interface is DisplayPort
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) modeset(0): Display is continuous-frequency
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (==) NVIDIA(G0): Depth 24, (==) framebuffer bpp 32
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (==) NVIDIA(G0): RGB weight 888
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (==) NVIDIA(G0): Default visual is TrueColor
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (==) NVIDIA(G0): Using gamma correction (1.0, 1.0, 1.0)
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (**) Option "AllowNVIDIAGpuScreens"
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) Applying OutputClass "nvidia" options to /dev/dri/card0
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (**) NVIDIA(G0): Option "AllowEmptyInitialConfiguration"
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (**) NVIDIA(G0): Enabling 2D acceleration
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) Loading sub module "glxserver_nvidia"
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) LoadModule: "glxserver_nvidia"
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) Loading /usr/lib/x86_64-linux-gnu/nvidia/xorg/libglxserver_nvidia.so
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) Module glxserver_nvidia: vendor="NVIDIA Corporation"
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA GLX Module  550.107.02  Wed Jul 24 23:31:40 UTC 2024
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA: The X server supports PRIME Render Offload.
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (--) NVIDIA(0): Valid display device(s) on GPU-0 at PCI:1:0:0
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (--) NVIDIA(0):     DFP-0
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0): NVIDIA GPU NVIDIA GeForce GTX 1650 (TU117-A) at PCI:1:0:0
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0):     (GPU-0)
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (--) NVIDIA(G0): Memory: 4194304 kBytes
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (--) NVIDIA(G0): VideoBIOS: 90.17.8d.40.75
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0): Detected PCI Express Link width: 16X
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (--) NVIDIA(GPU-0): DFP-0: disconnected
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (--) NVIDIA(GPU-0): DFP-0: 165.0 MHz maximum pixel clock
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (--) NVIDIA(GPU-0):
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0): Validated MetaModes:
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0):     "NULL"
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0): Virtual screen size determined to be 640 x 480
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (WW) NVIDIA(G0): Unable to get display device for DPI computation.
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (==) NVIDIA(G0): DPI set to (75, 75); computed from built-in default
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (WW) NVIDIA: Failed to bind sideband socket to
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (WW) NVIDIA:     '/var/run/nvidia-xdriver-9c06fd74' Permission denied
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA: Reserving 24576.00 MB of virtual memory for indirect memory
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA:     access.
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0): ACPI: failed to connect to the ACPI event daemon; the daemon
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0):     may not be running or the "AcpidSocketPath" X
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0):     configuration option may not be set correctly.  When the
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0):     ACPI event daemon is available, the NVIDIA X driver will
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0):     try to use it to receive ACPI event notifications.  For
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0):     details, please see the "ConnectToAcpid" and
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0):     "AcpidSocketPath" X configuration options in Appendix B: X
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0):     Config Options in the README.
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0): Setting mode "NULL"
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (==) NVIDIA(G0): Disabling shared memory pixmaps
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (==) NVIDIA(G0): Backing store enabled
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (==) NVIDIA(G0): Silken mouse enabled
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (==) NVIDIA(G0): DPMS enabled
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0): [DRI2] Setup complete
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) NVIDIA(G0): [DRI2]   VDPAU driver: nvidia
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) config/udev: Adding input device HDA NVidia HDMI/DP,pcm=3 (/dev/input/event9)
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) config/udev: Adding input device HDA NVidia HDMI/DP,pcm=7 (/dev/input/event10)
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) config/udev: Adding input device HDA NVidia HDMI/DP,pcm=8 (/dev/input/event11)
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) config/udev: Adding input device HDA NVidia HDMI/DP,pcm=9 (/dev/input/event12)
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) config/udev: Adding input device Intel HID events (/dev/input/event6)
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (**) Intel HID events: Applying InputClass "libinput keyboard catchall"
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) Using input driver 'libinput' for 'Intel HID events'
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (**) Intel HID events: always reports core events
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) event6  - Intel HID events: is tagged by udev as: Keyboard
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) event6  - Intel HID events: device is a keyboard
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) event6  - Intel HID events: device removed
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) XINPUT: Adding extended input device "Intel HID events" (type: KEYBOARD, id 14)
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) event6  - Intel HID events: is tagged by udev as: Keyboard
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) event6  - Intel HID events: device is a keyboard
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) config/udev: Adding input device Intel HID 5 button array (/dev/input/event7)
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (**) Intel HID 5 button array: Applying InputClass "libinput keyboard catchall"
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) Using input driver 'libinput' for 'Intel HID 5 button array'
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (**) Intel HID 5 button array: always reports core events
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) event7  - Intel HID 5 button array: is tagged by udev as: Keyboard
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) event7  - Intel HID 5 button array: device is a keyboard
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) event7  - Intel HID 5 button array: device removed
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) XINPUT: Adding extended input device "Intel HID 5 button array" (type: KEYBOARD, id 15)
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) event7  - Intel HID 5 button array: is tagged by udev as: Keyboard
Oct 12 14:38:43 dev /usr/libexec/gdm-x-session[9045]: (II) event7  - Intel HID 5 button array: device is a keyboard
Oct 12 14:38:47 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to write source OUI
Oct 12 14:38:53 dev kernel: i915 0000:00:02.0: [drm] *ERROR* [CONNECTOR:236:eDP-1][ENCODER:235:DDI A/PHY A][DPRX] Failed to enable link training
Oct 12 14:38:56 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:39:00 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:39:03 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:39:08 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:39:14 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to write source OUI
Oct 12 14:39:20 dev kernel: i915 0000:00:02.0: [drm] *ERROR* [CONNECTOR:236:eDP-1][ENCODER:235:DDI A/PHY A][DPRX] Failed to enable link training
Oct 12 14:39:23 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:39:27 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:39:31 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:39:35 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:39:41 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to write source OUI
Oct 12 14:39:47 dev kernel: i915 0000:00:02.0: [drm] *ERROR* [CONNECTOR:236:eDP-1][ENCODER:235:DDI A/PHY A][DPRX] Failed to enable link training
Oct 12 14:39:50 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:39:54 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:39:58 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:40:03 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
Oct 12 14:40:09 dev kernel: i915 0000:00:02.0: [drm] *ERROR* Failed to write source OUI
```
# Resolution
```bash
sudo nano /etc/default/grub

```
Inside grup file
```bash
GRUB_CMDLINE_LINUX_DEFAULT="quiet splash mem_sleep_default=deep i915.enable_psr=0 i915.enable_dc=0 nouveau.modeset=0 nvidia.NVreg_PreserveVideoMemoryAllocations=1"

# Add this line too
i915.enable_dc=0

```
1. The `GRUB_CMDLINE_LINUX_DEFAULT` line configures the Linux kernel with options like enabling deep sleep (`mem_sleep_default=deep`), disabling Intel's Panel Self Refresh (`i915.enable_psr=0`), and managing NVIDIA and Nouveau drivers for optimal performance.

2. `i915.enable_dc=0` disables deeper power-saving states for Intel graphics to prevent potential stability issues during suspend/resume cycles.
```bash
sudo prime-select intel

```
Just to make sure you are intel by default.

# Wakeup logs after above changes
```
Oct 12 15:25:06 dev kernel: PM: suspend exit
Oct 12 15:25:06 dev systemd[1]: systemd-suspend.service: Deactivated successfully.
Oct 12 15:25:06 dev systemd[1]: Finished systemd-suspend.service - System Suspend.
Oct 12 15:25:06 dev systemd[1]: Reached target suspend.target - Suspend.
Oct 12 15:25:06 dev systemd-logind[937]: Operation 'suspend' finished.
Oct 12 15:25:06 dev systemd[1]: Starting nvidia-resume.service - NVIDIA system resume actions...
Oct 12 15:25:06 dev systemd[1]: Stopped target suspend.target - Suspend.
Oct 12 15:25:06 dev suspend[3716]: nvidia-resume.service
Oct 12 15:25:06 dev logger[3716]: <13>Oct 12 15:25:06 suspend: nvidia-resume.service
Oct 12 15:25:06 dev systemd[1]: nvidia-resume.service: Deactivated successfully.
Oct 12 15:25:06 dev systemd[1]: Finished nvidia-resume.service - NVIDIA system resume actions.

```
By the way I am on dual boot with windows. Below are my laptop specs

# System Specs
```
System:
  Host: dev Kernel: 6.8.0-45-generic arch: x86_64 bits: 64
  Desktop: GNOME v: 46.0 Distro: Ubuntu 24.04.1 LTS (Noble Numbat)
Machine:
  Type: Laptop System: HP product: Victus by HP Gaming Laptop 15-fa0xxx v: N/A
    serial: <superuser required>
  Mobo: HP model: 8A50 v: 37.55 serial: <superuser required> UEFI: AMI
    v: F.26 date: 03/20/2024
CPU:
  Info: 8-core (4-mt/4-st) model: 12th Gen Intel Core i5-12450H bits: 64
    type: MST AMCP cache: L2: 7 MiB
  Speed (MHz): avg: 465 min/max: 400/4400:3300 cores: 1: 515 2: 400 3: 590
    4: 400 5: 400 6: 400 7: 441 8: 400 9: 400 10: 464 11: 400 12: 781
Graphics:
  Device-1: Intel Alder Lake-P GT1 [UHD Graphics] driver: i915 v: kernel
  Device-2: NVIDIA TU117M [GeForce GTX 1650 Mobile / Max-Q] driver: N/A
  Device-3: Quanta HP Wide Vision HD Camera driver: uvcvideo type: USB
  Display: wayland server: X.Org v: 23.2.6 with: Xwayland v: 23.2.6
    compositor: gnome-shell driver: X: loaded: N/A
    unloaded: fbdev,modesetting,vesa dri: iris gpu: i915
    resolution: 1920x1080~144Hz
  API: EGL v: 1.5 drivers: iris,swrast
    platforms: wayland,x11,surfaceless,device
  API: OpenGL v: 4.6 compat-v: 4.5 vendor: intel mesa v: 24.0.9-0ubuntu0.1
    renderer: Mesa Intel Graphics (ADL GT2)
Info:
  Memory: total: 16 GiB note: est. available: 15.29 GiB used: 2.84 GiB (18.6%)
  Processes: 326 Uptime: 12m Shell: Bash inxi: 3.3.34

```
