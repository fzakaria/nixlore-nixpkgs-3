From: "ookhoi" <ookhoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Nvidia Prime
Date: Thu, 18 Jan 2018 09:19:56 +0000
Message-ID: <33624.c358585906@nixpkgs.nixlore.dev>
In-Reply-To: <33624@nixpkgs.nixlore.dev>
References: <33624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33624#issuecomment-358585906
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```[ 4576.030708] bbswitch: enabling discrete graphics
[ 4576.204475] nvidia-nvlink: Nvlink Core is being initialized, major device number 243
[ 4576.204647] nvidia 0000:01:00.0: vgaarb: changed VGA decodes: olddecodes=none,decodes=none:owns=io+mem
[ 4576.204732] NVRM: loading NVIDIA UNIX x86_64 Kernel Module  387.34  Tue Nov 21 03:09:00 PST 2017 (using threaded interrupts)
[ 4576.207078] nvidia-modeset: Loading NVIDIA Kernel Mode Setting Driver for UNIX platforms  387.34  Tue Nov 21 02:09:45 PST 2017
[ 4576.208402] [drm] [nvidia-drm] [GPU ID 0x00000100] Loading driver
[ 4576.208404] [drm] Initialized nvidia-drm 0.0.0 20160202 for 0000:01:00.0 on minor 0
[ 4576.212375] nvidia-uvm: Loaded the UVM driver in 8 mode, major device number 242
[ 4577.267955] resource sanity check: requesting [mem 0x000a0000-0x000fffff], which spans more than PCI Bus 0000:00 [mem 0x000a0000-0x000bffff window]
[ 4577.268053] caller _nv001193rm+0x166/0x1c0 [nvidia] mapping multiple BARs
[ 4577.876691] NVRM: RmInitAdapter failed! (0x26:0xffff:1115)
[ 4577.876796] NVRM: rm_init_adapter failed for device bearing minor number 0
[ 4583.723754] refused connection: IN=wlan0 OUT= MAC=a4:34:d9:6f:59:7d:d2:ce:1e:1c:68:88:86:dd SRC=2001:0981:9652:0001:d0ce:1eff:fe1c:6888 DST=2001:0981:9652:0001:a634:d9ff:fe6f:597d LEN=80 TC=0 HOPLIMIT=255 FLOWLBL=0 PROTO=TCP SPT=41854 DPT=80 WINDOW=5728 RES=0x00 SYN URGP=0 
[ 4586.796713] refused connection: IN=wlan0 OUT= MAC=a4:34:d9:6f:59:7d:d2:ce:1e:1c:68:88:86:dd SRC=2001:0981:9652:0001:d0ce:1eff:fe1c:6888 DST=2001:0981:9652:0001:a634:d9ff:fe6f:597d LEN=80 TC=0 HOPLIMIT=255 FLOWLBL=0 PROTO=TCP SPT=41854 DPT=80 WINDOW=5728 RES=0x00 SYN URGP=0 
[ 4592.735891] refused connection: IN=wlan0 OUT= MAC=a4:34:d9:6f:59:7d:d2:ce:1e:1c:68:88:86:dd SRC=2001:0981:9652:0001:d0ce:1eff:fe1c:6888 DST=2001:0981:9652:0001:a634:d9ff:fe6f:597d LEN=80 TC=0 HOPLIMIT=255 FLOWLBL=0 PROTO=TCP SPT=41854 DPT=80 WINDOW=5728 RES=0x00 SYN URGP=0 
[ 4592.735905] refused connection: IN=wlan0 OUT= MAC=a4:34:d9:6f:59:7d:d2:ce:1e:1c:68:88:08:00 SRC=192.168.178.67 DST=192.168.178.24 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=10123 DF PROTO=TCP SPT=56884 DPT=80 WINDOW=5840 RES=0x00 SYN URGP=0 
[ 4593.042451] nvidia-uvm: Unloaded the UVM driver in 8 mode
[ 4593.052358] [drm] [nvidia-drm] [GPU ID 0x00000100] Unloading driver
[ 4593.065556] nvidia-modeset: Unloading
[ 4593.073479] nvidia-nvlink: Unregistered the Nvlink Core, major device number 243
[ 4593.087215] bbswitch: disabling discrete graphics
[ 4593.098587] pci 0000:01:00.0: Refused to change power state, currently in D0
```

```# systemctl status nvidia-optimus
● nvidia-optimus.service - X11 Server nvidia-optimus
   Loaded: loaded (/nix/store/nrilxmpn1hji9rz3sqvd95dvlvg1i0xy-unit-nvidia-optimus.service/nvidia-optimus.service; linked; vendor preset: enabled)
   Active: active (running) since Thu 2018-01-18 10:19:06 CET; 11s ago
  Process: 23495 ExecStopPost=/nix/store/nk5jx6d5svshfadgzp1kz63s57jqafq2-unit-script/bin/nvidia-optimus-post-stop (code=exited, status=0/SUCCESS)
  Process: 23532 ExecStartPre=/nix/store/ml1dvavf8n9n7d1s7qmr22dwq03v98r2-unit-script/bin/nvidia-optimus-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 23571 (xdm)
    Tasks: 1 (limit: 4915)
   CGroup: /system.slice/nvidia-optimus.service
           └─23571 /nix/store/i26y1hqs5ahq1ampyykc2g5i41cg862x-xdm-1.1.11/bin/xdm -nodaemon -resources /nix/store/jkb6f9qc35f98507gn2n7l9gprhvk5qw-Xresources -server :1 local /ni>

Jan 18 10:19:08 p70 nvidia-optimus[23571]: Fatal server error:
Jan 18 10:19:08 p70 nvidia-optimus[23571]: (EE) no screens found(EE)
Jan 18 10:19:08 p70 nvidia-optimus[23571]: (EE)
Jan 18 10:19:08 p70 nvidia-optimus[23571]: Please consult the The X.Org Foundation support
Jan 18 10:19:08 p70 nvidia-optimus[23571]:          at http://wiki.x.org
Jan 18 10:19:08 p70 nvidia-optimus[23571]:  for help.
Jan 18 10:19:08 p70 nvidia-optimus[23571]: (EE) Please also check the log file at "/dev/null" for additional information.
Jan 18 10:19:08 p70 nvidia-optimus[23571]: (EE)
Jan 18 10:19:08 p70 nvidia-optimus[23571]: (EE) Server terminated with error (1). Closing log file.
Jan 18 10:19:08 p70 nvidia-optimus[23571]: xdm error (pid 23571): server unexpectedly died
```
