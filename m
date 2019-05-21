From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM crashes in nixos-unstable
Date: Tue, 21 May 2019 22:45:38 +0000
Message-ID: <61840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61840
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With the latest channels/nixos-unstable (971b731fc18c86569211a460ef62e1d8001799e9), the SDDM login does not show up because it crashes. Log:
```
maj 22 00:28:27 nixos sddm[1222]: Greeter session started successfully
maj 22 00:28:27 nixos sddm-greeter[1267]: High-DPI autoscaling not Enabled
maj 22 00:28:27 nixos sddm-greeter[1267]: Reading from "/nix/store/96jnr69m7shgql6rv18zzwh94l9ad9hc-desktops/share/xsessions/plasma5.desktop"
maj 22 00:28:27 nixos sddm-greeter[1267]: Reading from "/nix/store/96jnr69m7shgql6rv18zzwh94l9ad9hc-desktops/share/xsessions/xfce.desktop"
maj 22 00:28:27 nixos sddm-greeter[1267]: Reading from "/nix/store/96jnr69m7shgql6rv18zzwh94l9ad9hc-desktops/share/xsessions/xterm.desktop"
maj 22 00:28:27 nixos sddm-greeter[1267]: Loading theme configuration from "/run/current-system/sw/share/sddm/themes/breeze/theme.conf"
maj 22 00:28:27 nixos sddm-greeter[1267]: Connected to the daemon.
maj 22 00:28:27 nixos sddm[1222]: Message received from greeter: Connect
maj 22 00:28:27 nixos sddm-greeter[1267]: Loading file:///run/current-system/sw/share/sddm/themes/breeze/Main.qml...
maj 22 00:28:27 nixos sddm-greeter[1267]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is QGuiApplication(0x7ffc969f1f40), parent's thread is QThread(0xec51b0), current thread is QThread(0x13a7ff0)
maj 22 00:28:27 nixos sddm-greeter[1267]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is QGuiApplication(0x7ffc969f1f40), parent's thread is QThread(0xec51b0), current thread is QThread(0x13a7ff0)
maj 22 00:28:27 nixos sddm-greeter[1267]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is QGuiApplication(0x7ffc969f1f40), parent's thread is QThread(0xec51b0), current thread is QThread(0x13a7ff0)
maj 22 00:28:27 nixos sddm-greeter[1267]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is QGuiApplication(0x7ffc969f1f40), parent's thread is QThread(0xec51b0), current thread is QThread(0x13a7ff0)
maj 22 00:28:27 nixos sddm-greeter[1267]: QObject::installEventFilter(): Cannot filter events for objects in a different thread.
maj 22 00:28:27 nixos kernel: show_signal_msg: 79 callbacks suppressed
maj 22 00:28:27 nixos kernel: QQmlThread[1269]: segfault at 20 ip 00007fbc710646e0 sp 00007fbc5dd9ce00 error 4 in libQt5Qml.so.5.12.0[7fbc70f2f000+48d000]
maj 22 00:28:27 nixos kernel: Code: c0 48 83 79 20 00 0f 85 6e 01 00 00 49 89 d5 8b 12 4d 89 c7 85 d2 74 22 48 8b 46 08 31 c9 48 8b 00 48 8b 40 10 48 85 c0 75 74 <0>
maj 22 00:28:27 nixos sddm-helper[1259]: [PAM] Closing session
maj 22 00:28:27 nixos sddm-helper[1259]: [PAM] Ended.
maj 22 00:28:27 nixos sddm[1222]: Auth: sddm-helper exited with 11
maj 22 00:28:27 nixos sddm[1222]: Greeter stopped.
```
## Technical details
NVidia drivers with `hardware.nvidia.optimus_prime.enable = true`.

Tried reverting the update from 0.18.0 0.18.1, did not help. Issue does not exist on 19.03.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61840
