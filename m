From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: ship dbus system services
Date: Thu, 23 Apr 2020 11:33:28 +0000
Message-ID: <85855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85855
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Systemd ships dbus system services (in `${pkgs.systemd}/share/dbus-1/system-services/*.service`), which are used for dbus system activation (see https://dbus.freedesktop.org/doc/system-activation.txt)

This includes some of the units shipped with systemd itself:
```
-r--r--r-- 1 root root 482 Jan  1  1970 org.freedesktop.hostname1.service
-r--r--r-- 1 root root 513 Jan  1  1970 org.freedesktop.import1.service
-r--r--r-- 1 root root 513 Jan  1  1970 org.freedesktop.locale1.service
-r--r--r-- 1 root root 511 Jan  1  1970 org.freedesktop.login1.service
-r--r--r-- 1 root root 515 Jan  1  1970 org.freedesktop.machine1.service
-r--r--r-- 1 root root 515 Jan  1  1970 org.freedesktop.network1.service
-r--r--r-- 1 root root 515 Jan  1  1970 org.freedesktop.resolve1.service
-r--r--r-- 1 root root 462 Jan  1  1970 org.freedesktop.systemd1.service
-r--r--r-- 1 root root 517 Jan  1  1970 org.freedesktop.timedate1.service
-r--r--r-- 1 root root 517 Jan  1  1970 org.freedesktop.timesync1.service
```

We currently don't have the proper tooling ready to make these available in NixOS.

Also, we shouldn't blindly enable all. For example, we might not want to enable `share/dbus-1/system-services/org.freedesktop.resolve1.service, if resolved is enabled.

Originally discovered in #85794, but it always hasn't worked, so it's not a regression.

**Notify maintainers**
@andir @NinjaTrappeur @Mic92 @arianvp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85855
