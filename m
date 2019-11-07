From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System partly frozen
Date: Thu, 07 Nov 2019 15:57:57 +0000
Message-ID: <72984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72984
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I selected text in the micro editor in Pantheon terminal. Then i clicked on a browser window, but the click was not recognized.

I noticed that

- i can't click anywhere
- i can't type
- even the CAPSLOCK indicator light on they keyboard don't turns on (also happens when everything freezes including kernel)
- the time is frozen in the menu bar
- but i can still move the mouse (which is strange)

I never had this exact behavior on any computer. When RAM is full, linux freezes for some minutes, but CAPSLOCK still works. When the kernel freezes, i can't move the mouse and there is nothing in the syslog.

I actually have entries in the syslog for that time:
```
Nov 07 15:37:29 ethmoid dhcpcd[1493]: RA from non local address fd42:655d:2ac2:d8d6::1
Nov 07 15:40:50 ethmoid kernel: CPU1: Core temperature above threshold, cpu clock throttled (total events = 1424382)
Nov 07 15:40:50 ethmoid kernel: CPU3: Core temperature above threshold, cpu clock throttled (total events = 1424382)
Nov 07 15:40:50 ethmoid kernel: CPU0: Package temperature above threshold, cpu clock throttled (total events = 2142920)
Nov 07 15:40:50 ethmoid kernel: CPU2: Package temperature above threshold, cpu clock throttled (total events = 2142920)
Nov 07 15:40:50 ethmoid kernel: CPU3: Package temperature above threshold, cpu clock throttled (total events = 2142920)
Nov 07 15:40:50 ethmoid kernel: CPU1: Package temperature above threshold, cpu clock throttled (total events = 2142920)
Nov 07 15:40:50 ethmoid kernel: CPU2: Package temperature/speed normal
Nov 07 15:40:50 ethmoid kernel: CPU0: Package temperature/speed normal
Nov 07 15:40:50 ethmoid kernel: CPU3: Core temperature/speed normal
Nov 07 15:40:50 ethmoid kernel: CPU1: Core temperature/speed normal
Nov 07 15:40:50 ethmoid kernel: CPU3: Package temperature/speed normal
Nov 07 15:40:50 ethmoid kernel: CPU1: Package temperature/speed normal
Nov 07 15:40:52 ethmoid io.elementary.cerbere.desktop[1415]: [1796:1796:1107/154052.311762:ERROR:buffer_manager.cc(488)] [.DisplayCompositor]GL ERROR :GL_INVALID_OPERATION : glBufferData: <- error from previous GL command
Nov 07 15:40:53 ethmoid io.elementary.cerbere.desktop[1415]: [1796:1796:1107/154053.662833:ERROR:buffer_manager.cc(488)] [.DisplayCompositor]GL ERROR :GL_INVALID_OPERATION : glBufferData: <- error from previous GL command
Nov 07 15:40:55 ethmoid zeitgeist-datah[1433]: zeitgeist-datahub.vala:207: Error during inserting events: GDBus.Error:org.gnome.zeitgeist.EngineError.InvalidArgument: Incomplete event: interpretation, manifestation and actor are required
Nov 07 15:40:55 ethmoid zeitgeist-datah[1433]: zeitgeist-datahub.vala:207: Error during inserting events: GDBus.Error:org.gnome.zeitgeist.EngineError.InvalidArgument: Incomplete event: interpretation, manifestation and actor are required
Nov 07 15:41:09 ethmoid io.elementary.cerbere.desktop[1415]: [1796:1796:1107/154109.494469:ERROR:buffer_manager.cc(488)] [.DisplayCompositor]GL ERROR :GL_INVALID_OPERATION : glBufferData: <- error from previous GL command
Nov 07 15:41:15 ethmoid io.elementary.cerbere.desktop[1415]: [1796:1796:1107/154115.508707:ERROR:buffer_manager.cc(488)] [.DisplayCompositor]GL ERROR :GL_INVALID_OPERATION : glBufferData: <- error from previous GL command
Nov 07 15:41:51 ethmoid io.elementary.cerbere.desktop[1415]: [1796:1796:1107/154151.055447:ERROR:buffer_manager.cc(488)] [.DisplayCompositor]GL ERROR :GL_INVALID_OPERATION : glBufferData: <- error from previous GL command
Nov 07 15:42:15 ethmoid syncthing[28169]: [YWRW6] 15:42:15 INFO: quic://0.0.0.0:22000 detected NAT type: Symmetric NAT
Nov 07 15:42:15 ethmoid syncthing[28169]: [YWRW6] 15:42:15 INFO: quic://0.0.0.0:22000 resolved external address quic://85.220.128.115:55953 (via stun.syncthing.net:3478)
Nov 07 15:42:25 ethmoid io.elementary.cerbere.desktop[1415]: Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
Nov 07 15:46:23 ethmoid dhcpcd[1493]: RA from non local address fd42:655d:2ac2:d8d6::1
Nov 07 15:47:25 ethmoid syncthing[28169]: [YWRW6] 15:47:25 INFO: quic://0.0.0.0:22000 detected NAT type: Symmetric NAT
Nov 07 15:47:25 ethmoid syncthing[28169]: [YWRW6] 15:47:25 INFO: quic://0.0.0.0:22000 resolved external address quic://85.220.128.115:62229 (via stun.syncthing.net:3478)
Nov 07 15:49:59 ethmoid systemd-logind[971]: Lid closed.
Nov 07 15:50:21 ethmoid systemd-logind[971]: Lid opened.
Nov 07 15:51:44 ethmoid systemd-logind[971]: Power key pressed.
Nov 07 15:52:00 ethmoid systemd-logind[971]: Power key pressed.
Nov 07 15:52:16 ethmoid systemd-logind[971]: Power key pressed.
Nov 07 15:52:35 ethmoid syncthing[28169]: [YWRW6] 15:52:35 INFO: quic://0.0.0.0:22000 detected NAT type: Symmetric NAT
Nov 07 15:52:35 ethmoid syncthing[28169]: [YWRW6] 15:52:35 INFO: quic://0.0.0.0:22000 resolved external address quic://85.220.128.115:56305 (via stun.syncthing.net:3478)
Nov 07 15:53:19 ethmoid systemd-logind[971]: Power key pressed.
Nov 07 15:53:23 ethmoid systemd-logind[971]: Power key pressed.
Nov 07 15:53:28 ethmoid systemd-logind[971]: Power key pressed.
Nov 07 15:53:30 ethmoid systemd-logind[971]: Power key pressed.
Nov 07 15:53:32 ethmoid systemd-logind[971]: Power key pressed.
Nov 07 15:53:35 ethmoid systemd-logind[971]: Power key pressed.
-- Reboot --
Nov 07 15:55:25 ethmoid kernel: Linux version 4.19.81 (nixbld@localhost) (gcc version 8.3.0 (GCC)) #1-NixOS SMP Tue Oct 29 08:20:09 UTC 2019
```
The frozen time showed 15:42.

**To Reproduce**
it is not reproducible

**Expected behavior**
stable system

**Additional context**

I'm using the Pantheon desktp with X11.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 19.09.1019.c5aabb0d603 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1019.c5aabb0d603, nixos-hardware, nixos-unstable-20.03pre200231.7827d3f4497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

My config.: https://github.com/davidak/nixos-config/blob/master/machines/ethmoid/configuration.nix

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.xserver.desktopManager.pantheon
```
cc @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72984
