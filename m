From: "jamesray1" <jamesray1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warning: Nix search path entry 'nixpkgs' does not exist, ignoring
Date: Fri, 21 Jun 2019 07:15:04 +0000
Message-ID: <63602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63602
X-GitHub-Login: jamesray1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```shell
$ nix-shell https://holochain.love
unpacking 'https://holochain.love'...
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at /nix/store/2wyxwa5902pa00kf4wm2gmr8npxvw12q-holochain.love/nixpkgs/nixpkgs.nix:3:19
(use '--show-trace' to show detailed location information)
```
### Steps to reproduce

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 12:18:21  jr@fm  ~  ⬡ v8.16.0 
$ nix-shell -p nix-info --run "nix-info -m"
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:13

 17:13:10  ✘  jr@fm  ~  ⬡ v8.16.0 
$ inxi -Fxxx
System:    Host: fm Kernel: 5.1.9-2-MANJARO x86_64 bits: 64 compiler: gcc v: 8.3.0 Desktop: KDE Plasma 5.16.80 tk: Qt 5.12.3 
           wm: kwin_x11 dm: SDDM Distro: Manjaro Linux 
Machine:   Type: Desktop Mobo: ASUSTeK model: TUF B450M-PLUS GAMING v: Rev X.0x serial: <root required> 
           UEFI: American Megatrends v: 1002 date: 03/07/2019 
CPU:       Topology: 8-Core model: AMD Ryzen 7 2700X bits: 64 type: MT MCP arch: Zen+ rev: 2 L2 cache: 4096 KiB 
           flags: avx avx2 lm nx pae sse sse2 sse3 sse4_1 sse4_2 sse4a ssse3 svm bogomips: 118220 
           Speed: 2726 MHz min/max: 2200/3700 MHz boost: enabled Core speeds (MHz): 1: 2179 2: 2020 3: 1874 4: 1837 5: 2803 
           6: 1736 7: 1727 8: 2504 9: 1999 10: 1855 11: 2281 12: 1823 13: 1721 14: 2008 15: 2715 16: 1978 
Graphics:  Device-1: NVIDIA TU104 [GeForce RTX 2080] vendor: ASUSTeK driver: nvidia v: 430.26 bus ID: 07:00.0 
           chip ID: 10de:1e82 
           Display: x11 server: X.Org 1.20.5 driver: nvidia compositor: kwin_x11 tty: N/A 
           OpenGL: renderer: GeForce RTX 2080/PCIe/SSE2 v: 4.6.0 NVIDIA 430.26 direct render: Yes 
Audio:     Device-1: NVIDIA vendor: ASUSTeK driver: snd_hda_intel v: kernel bus ID: 07:00.1 chip ID: 10de:10f8 
           Device-2: Advanced Micro Devices [AMD] Family 17h HD Audio vendor: ASUSTeK driver: snd_hda_intel v: kernel 
           bus ID: 09:00.3 chip ID: 1022:1457 
           Device-3: Microsoft type: USB driver: snd-usb-audio,uvcvideo bus ID: 1-1:2 chip ID: 045e:0810 
           Sound Server: ALSA v: k5.1.9-2-MANJARO 
Network:   Device-1: Realtek RTL8111/8168/8411 PCI Express Gigabit Ethernet vendor: ASUSTeK driver: r8168 v: 8.047.01-NAPI 
           port: f000 bus ID: 05:00.0 chip ID: 10ec:8168 
           IF: enp5s0 state: up speed: 100 Mbps duplex: half mac: 40:b0:76:5c:8c:4c 
Drives:    Local Storage: total: 1.36 TiB used: 26.18 GiB (1.9%) 
           ID-1: /dev/nvme0n1 vendor: Samsung model: SSD 970 EVO Plus 500GB size: 465.76 GiB speed: 31.6 Gb/s lanes: 4 
           serial: S4EVNG0M116780W rev: 1B2QEXM7 scheme: GPT 
           ID-2: /dev/sda type: USB vendor: Seagate model: Expansion size: 931.51 GiB serial: NA8GPRR8 rev: 0707 scheme: MBR 
Partition: ID-1: / size: 389.04 GiB used: 26.18 GiB (6.7%) fs: ext4 dev: /dev/nvme0n1p2 
           ID-2: swap-1 size: 69.20 GiB used: 0 KiB (0.0%) fs: swap dev: /dev/nvme0n1p3 
Sensors:   System Temperatures: cpu: 29.0 C mobo: N/A gpu: nvidia temp: 25 C 
           Fan Speeds (RPM): cpu: 0 gpu: nvidia fan: 20% 
Info:      Processes: 325 Uptime: 7h 07m Memory: 62.91 GiB used: 4.99 GiB (7.9%) Init: systemd v: 242 Compilers: gcc: 8.3.0 
           Shell: zsh v: 5.7.1 running in: code inxi: 3.0.34 

 17:13:34  jr@fm  ~  ⬡ v8.16.0 
```
Also
```
 11:35:22  ✘  jr@fm  ~  ⬡ v8.16.0 
$ echo $NIX_PATH


 12:14:39  jr@fm  ~  ⬡ v8.16.0  33m58s 
$ nix-shell https://holochain.love --show-trace -I /nix/store/2wyxwa5902pa00kf4wm2gmr8npxvw12q-holochain.love/nixpkgs/nixpkgs.nix
error: while evaluating the file '/nix/store/2wyxwa5902pa00kf4wm2gmr8npxvw12q-holochain.love/nixpkgs/nixpkgs.nix':
file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at /nix/store/2wyxwa5902pa00kf4wm2gmr8npxvw12q-holochain.love/nixpkgs/nixpkgs.nix:3:19

 12:15:23  ✘  jr@fm  ~  ⬡ v8.16.0 
$ nix-shell https://holochain.love --show-trace -I nixpkgs                                                                       
warning: Nix search path entry 'nixpkgs' does not exist, ignoring
error: while evaluating the file '/nix/store/2wyxwa5902pa00kf4wm2gmr8npxvw12q-holochain.love/nixpkgs/nixpkgs.nix':
file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at /nix/store/2wyxwa5902pa00kf4wm2gmr8npxvw12q-holochain.love/nixpkgs/nixpkgs.nix:3:19
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63602
