From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS doesn't support getting hostname from DHCP server
Date: Mon, 02 Dec 2019 18:33:26 +0000
Message-ID: <74847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74847
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

From `man configuration.nix`:
```
networking.hostName
  The name of the machine. Leave it empty if you want to obtain it from a DHCP server (if using DHCP).
```
So having empty hostname is supposed to work.

However, this happens when setting `networking.hostName = ""` and booting on a network where the DHCP server passes the hostname "clientA" to the NixOS machine:
```
localhost NetworkManager[928]: <warn>  [1575302169.8262] hostname: couldn't set the system hostname to 'clientA' using hostnamed: GDBus.Error:org.freedesktop.DBus.Error.NotSupported: Changing system settings via systemd is not supported on NixOS.
localhost NetworkManager[928]: <warn>  [1575302169.8263] policy: set-hostname: couldn't set the system hostname to 'clientA': (1) Operation not permitted
localhost NetworkManager[928]: <warn>  [1575302169.8263] policy: set-hostname: you should use hostnamed when systemd hardening is in effect!
```
**To Reproduce**
Steps to reproduce the behavior:
1. A network with DHCP server that gives hostname to client.
2. A NixOS client machine with `networking.hostName = ""`
3. Boot the client.
4. See that client hostname is not what the DHCP server asked and the system journal includes warning that the hostname could not be set.

**Expected behavior**
I expect the hostname given by the DHCP server to be set as a "transient hostname". https://www.freedesktop.org/software/systemd/man/hostnamectl.html.

**Additional context**
I'm runnign GNOME3 with NetworkManager. Perhaps non-NetworkManager setups work?

**Metadata**
NixOS 19.09.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74847
