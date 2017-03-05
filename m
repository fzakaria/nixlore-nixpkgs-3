From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wifi interface not working in Lenovo X1 Carbon
Date: Sun, 05 Mar 2017 16:46:21 +0000
Message-ID: <23534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23534
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A couple of weeks ago I realized that my Wifi stopped working. In retrospective, I should probably have rolled back to an earlier NixOS generation, but I did not think of it until now. Instead I eventually upgraded to 17.03 and hoped the problem would go away, but it did not. I also upgraded the Linux kernel to 4.10, but that did not solve the problem either.

Just to rule out any hardware problems, I started my laptop with Ubuntu and, as I suspected, the Wifi worked fine.

Here are some excerpt from my log:
```
...
Mar 05 16:37:05 nixos kernel: iwlwifi 0000:03:00.0: can't disable ASPM; OS doesn't have ASPM control
Mar 05 16:37:05 nixos kernel: iwlwifi 0000:03:00.0: loaded firmware version 18.168.6.1 op_mode iwldvm
Mar 05 16:37:05 nixos kernel: iwlwifi 0000:03:00.0: CONFIG_IWLWIFI_DEBUG disabled
Mar 05 16:37:05 nixos kernel: iwlwifi 0000:03:00.0: CONFIG_IWLWIFI_DEBUGFS disabled
Mar 05 16:37:05 nixos kernel: iwlwifi 0000:03:00.0: CONFIG_IWLWIFI_DEVICE_TRACING enabled
Mar 05 16:37:05 nixos kernel: iwlwifi 0000:03:00.0: Detected Intel(R) Centrino(R) Advanced-N 6205S AGN, REV=0xB0
Mar 05 16:37:05 nixos kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Disabled
Mar 05 16:37:05 nixos kernel: iwlwifi 0000:03:00.0 wlp3s0: renamed from wlan0
...
Mar 05 16:37:07 nixos kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Disabled
Mar 05 16:37:07 nixos kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Disabled
Mar 05 16:37:07 nixos kernel: iwlwifi 0000:03:00.0: Radio type=0x1-0x2-0x0
...
Mar 05 16:37:31 nixos kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Disabled
Mar 05 16:37:31 nixos kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Disabled
Mar 05 16:37:31 nixos kernel: iwlwifi 0000:03:00.0: Radio type=0x1-0x2-0x0
Mar 05 16:37:32 nixos kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Disabled
Mar 05 16:37:32 nixos kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Disabled
Mar 05 16:37:32 nixos kernel: iwlwifi 0000:03:00.0: Radio type=0x1-0x2-0x0
Mar 05 16:37:32 nixos kernel: IPv6: ADDRCONF(NETDEV_UP): wlp3s0: link is not ready
...
Mar 05 16:37:57 nixos NetworkManager[845]: <warn>  [1488728277.8654] device (wlp3s0): Activation: (wifi) association took too long, failing activation
Mar 05 16:37:57 nixos NetworkManager[845]: <warn>  [1488728277.8660] device (wlp3s0): Activation: failed for connection 'TN_24GHz_11E4D5'
Mar 05 16:37:57 nixos kernel: IPv6: ADDRCONF(NETDEV_UP): wlp3s0: link is not ready
Mar 05 16:37:58 nixos kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Disabled
Mar 05 16:37:58 nixos kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Disabled
Mar 05 16:37:58 nixos kernel: iwlwifi 0000:03:00.0: Radio type=0x1-0x2-0x0
Mar 05 16:37:58 nixos kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Disabled
Mar 05 16:37:58 nixos kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Disabled
Mar 05 16:37:58 nixos kernel: iwlwifi 0000:03:00.0: Radio type=0x1-0x2-0x0
Mar 05 16:37:58 nixos kernel: IPv6: ADDRCONF(NETDEV_UP): wlp3s0: link is not ready
...

```
I do not know if I have missed something vital when setting up my wifi connection, but I do not think so. See more under 'Steps to reproduce'.

If you need more information from my log, I will gladly provide you with that.

### Steps to reproduce

`mikael@nixos> nmcli con add type wifi con-name TN_24GHz_11E4D5 ifname wlp3s0 ssid TN_24GHz_11E4D5`
```
mikael@nixos> nmcli                                                                                                                                                                                                                                                    ...
wlp3s0: disconnected
        "Intel Centrino Advanced-N 6205 [Taylor Peak]"
        wifi (iwlwifi), 92:55:C4:21:86:12, hw, mtu 1500
...
```
```
mikael@nixos> nmcli con                                                                                                                                                                                                                                                ~
NAME                              UUID                                                         TYPE                DEVICE      
TN_24GHz_11E4D5          b0896f53-4605-4127-92ce-ecbd6b4b8a16  802-11-wireless  --          

```
```
mikael@nixos>  nmcli --ask con up id TN_24GHz_11E4D5                                                                                                                                                                                                                   ~
Error: Connection activation failed.

```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

17.03beta194.5b0c9d4 (Gorilla

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.7

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"17.03beta194.5b0c9d4"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23534
