From: "wpcarro" <wpcarro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keyboard works in BIOS but not anywhere else
Date: Wed, 31 Jul 2019 08:59:19 +0000
Message-ID: <65630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65630
X-GitHub-Login: wpcarro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
My keyboard recently stopped working. I tried rolling back to previous versions when my keyboard did work, but it appears the issue persists.

My keyboard fully works in BIOS but nowhere else.

I've tried asking for troubleshooting advice elsewhere, but I'm starting to think that this may be an issue with the Linux kernel. If anyone's interested, [here's the thread](https://www.reddit.com/r/NixOS/comments/cjct88/nixos_freezes_on_key_press/).

**To Reproduce**
Steps to reproduce the behavior:
1. Restart the computer. Press F2 to enter BIOS, type there and notice that the keyboard works.
2. Exit BIOS and continue the boot process.
3. Move the cursor with the trackpad. Notice that it works.
4. Try to type something. Notice that nothing happens.
5. Now try and move the cursor. Notice that *now* it also doesn't work.
6. Plug in a USB keyboard. Notice that the USB keyboard works.

**Expected behavior**
I expect to be able to use my laptop keyboard. I believe this is a drivers issues. Unfortunately, I'm unsure how to troubleshoot Linux keyboard drivers in general and on NixOS specifically; otherwise, I'd begin that process. Any pointers much appreciated.

**Additional context**
Tools I've used to attempt to debug:
- `xev` - nothing happens
- `sudo evtest <event>` - Tried this for all 21 `/dev/input/event*` options. Nothing observable except that the `BrightnessUp` and `BrightnessDown` key events are recognized. I ran this in X and outside of X to eliminate a variable.
- `sudo hexdump <event>` - Tried this too for all 21 `/dev/input/event*`. Nothing of note. This was maybe an unnecessary test.
- `xinput list` - Just to get a human readable list of inputs. In case anyone's interested, here's that output:
```
⎡ Virtual core pointer                    	id=2	[master pointer  (3)]
⎜   ↳ Virtual core XTEST pointer              	id=4	[slave  pointer  (2)]
⎜   ↳ Logitech USB Receiver Mouse             	id=10	[slave  pointer  (2)]
⎜   ↳ Logitech USB Receiver Consumer Control  	id=11	[slave  pointer  (2)]
⎜   ↳ HID 04d9:a088 Mouse                     	id=15	[slave  pointer  (2)]
⎜   ↳ ETPS/2 Elantech Touchpad                	id=18	[slave  pointer  (2)]
⎣ Virtual core keyboard                   	id=3	[master keyboard (2)]
    ↳ Virtual core XTEST keyboard             	id=5	[slave  keyboard (3)]
    ↳ Video Bus                               	id=6	[slave  keyboard (3)]
    ↳ Power Button                            	id=7	[slave  keyboard (3)]
    ↳ Sleep Button                            	id=8	[slave  keyboard (3)]
    ↳ Logitech USB Receiver                   	id=9	[slave  keyboard (3)]
    ↳ Logitech USB Receiver System Control    	id=12	[slave  keyboard (3)]
    ↳ HID 04d9:a088                           	id=13	[slave  keyboard (3)]
    ↳ HID 04d9:a088 Consumer Control          	id=14	[slave  keyboard (3)]
    ↳ HID 04d9:a088 System Control            	id=16	[slave  keyboard (3)]
    ↳ VGA WebCam: VGA WebCam                  	id=17	[slave  keyboard (3)]
    ↳ Acer WMI hotkeys                        	id=19	[slave  keyboard (3)]
    ↳ Logitech USB Receiver Consumer Control  	id=20	[slave  keyboard (3)]
````

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.60, NixOS, 19.03.173182.96151a48dd6 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

I'm using an Acer Aspire a315 in case that makes a difference. I've also read non-Linux-related forums about this issue and some Windows10 users recommend upgrading the keyboard drivers. Does anyone know how to do this in NixOS? This is a foreign concept to me.

Again: any pointers are graciously welcome!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65630
