From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dell XPS 13 9333 touchpad doesn't work on kernel 3.18
Date: Wed, 05 Aug 2015 20:25:22 +0000
Message-ID: <9133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9133
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrade to the latest master my touchpad stopped working.

As I found out the problem is kernel 3.18, when I change kernel to 3.14 everything works ok.

I switch kernel versions by changing pkgs/top-level/all-packages.nix:

```
-  linuxPackages = linuxPackages_3_18;
+  linuxPackages = linuxPackages_3_14;
```

The problem is very similar to one reported in https://bugs.archlinux.org/task/40921 There they claim that bug is fixed in 3.16, but there is people who experience the same issue on 3.16 kernel: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1386077

I don't know how to debug this kind of issues. xinput simple doesn't list a touchpad:

```
[ivan@nixos:~]$ cat xinput.txt.3.14 
⎡ Virtual core pointer                          id=2    [master pointer  (3)]
⎜   ↳ Virtual core XTEST pointer                id=4    [slave  pointer  (2)]
⎜   ↳ SYNAPTICS Synaptics Large Touch Screen    id=9    [slave  pointer  (2)]
⎜   ↳ SynPS/2 Synaptics TouchPad                id=12   [slave  pointer  (2)]
⎣ Virtual core keyboard                         id=3    [master keyboard (2)]
    ↳ Virtual core XTEST keyboard               id=5    [slave  keyboard (3)]
    ↳ Power Button                              id=6    [slave  keyboard (3)]
    ↳ Video Bus                                 id=7    [slave  keyboard (3)]
    ↳ Power Button                              id=8    [slave  keyboard (3)]
    ↳ Integrated_Webcam_HD                      id=10   [slave  keyboard (3)]
    ↳ AT Translated Set 2 keyboard              id=11   [slave  keyboard (3)]
    ↳ Dell WMI hotkeys                          id=13   [slave  keyboard (3)]

[ivan@nixos:~]$ cat xinput.txt.3.18
⎡ Virtual core pointer                          id=2    [master pointer  (3)]
⎜   ↳ Virtual core XTEST pointer                id=4    [slave  pointer  (2)]
⎜   ↳ SYNAPTICS Synaptics Large Touch Screen    id=9    [slave  pointer  (2)]
⎣ Virtual core keyboard                         id=3    [master keyboard (2)]
    ↳ Virtual core XTEST keyboard               id=5    [slave  keyboard (3)]
    ↳ Power Button                              id=6    [slave  keyboard (3)]
    ↳ Video Bus                                 id=7    [slave  keyboard (3)]
    ↳ Power Button                              id=8    [slave  keyboard (3)]
    ↳ Integrated_Webcam_HD                      id=10   [slave  keyboard (3)]
    ↳ AT Translated Set 2 keyboard              id=11   [slave  keyboard (3)]
    ↳ Dell WMI hotkeys                          id=12   [slave  keyboard (3)]
```

I'm not sure if this report fit nixos bugtracker. Probably this is a kernel problem, but also it can be some module-blacklisting problem. So I'm reporting this issue against nixos as the immediate vendor. Probably this issue should be forwarded somewhere.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9133
