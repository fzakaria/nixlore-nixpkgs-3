From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failure in stage-2-init
Date: Fri, 25 Mar 2016 14:18:52 +0000
Message-ID: <14199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14199
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Kernel: Linux 4.4.4 x86_64
- System: 16.09pre-git (Emu) (0bf8a1a86df67649893726d50761567121330006)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre78286.0bf8a1a

---

Stage 2 has failed twice in the past couple weeks, seemingly at random. The system boots, but many parts of the system (particularly things under `/var/run`) are not initialized.

Here's a small sample (grepping for "failed" and "no such"):

```
Mar 25 09:48:09 cstrahan-mbp-nixos systemd-udevd[106]: failed to get cgroup: No medium found
Mar 25 09:48:09 cstrahan-mbp-nixos stage-2-init: cp: cannot create regular file '/var/setuid-wrappers/ping': No such file or directory
Mar 25 09:48:09 cstrahan-mbp-nixos stage-2-init: /nix/store/4qqh9g0rykkgknfiy3n64v02z7fkfc0v-nixos-system-cstrahan-mbp-nixos-16.09pre-git/activate: line 132: /var/setuid-wrappers/ping.real: No such file or directory
Mar 25 09:48:09 cstrahan-mbp-nixos stage-2-init: chmod: cannot access '/var/setuid-wrappers/ping': No such file or directory
Mar 25 09:48:09 cstrahan-mbp-nixos stage-2-init: chown: cannot access '/var/setuid-wrappers/ping': No such file or directory
Mar 25 09:48:09 cstrahan-mbp-nixos stage-2-init: chmod: cannot access '/var/setuid-wrappers/ping': No such file or directory
Mar 25 09:48:09 cstrahan-mbp-nixos stage-2-init: cp: cannot create regular file '/var/setuid-wrappers/ping6': No such file or directory
Mar 25 09:48:09 cstrahan-mbp-nixos stage-2-init: /nix/store/4qqh9g0rykkgknfiy3n64v02z7fkfc0v-nixos-system-cstrahan-mbp-nixos-16.09pre-git/activate: line 143: /var/setuid-wrappers/ping6.real: No such file or directory
Mar 25 09:48:09 cstrahan-mbp-nixos stage-2-init: chmod: cannot access '/var/setuid-wrappers/ping6': No such file or directory
Mar 25 09:48:09 cstrahan-mbp-nixos stage-2-init: chown: cannot access '/var/setuid-wrappers/ping6': No such file or directory
Mar 25 09:48:09 cstrahan-mbp-nixos stage-2-init: chmod: cannot access '/var/setuid-wrappers/ping6': No such file or directory
... the rest of the setuid-wrappers fail ...
Mar 25 09:48:08 cstrahan-mbp-nixos systemd-modules-load[470]: Failed to insert 'atkbd': No such device
Mar 25 09:48:09 cstrahan-mbp-nixos systemd-sysctl[601]: Couldn't write '1' to 'net/net/ipv4/conf/all/promote_secondaries', ignoring: No such file or directory
Mar 25 09:48:09 cstrahan-mbp-nixos systemd-sysctl[601]: Couldn't write '0' to 'net/ipv4/conf/all_forwarding', ignoring: No such file or directory
Mar 25 09:48:09 cstrahan-mbp-nixos redshift[819]: Initialization of randr failed.
Mar 25 09:48:09 cstrahan-mbp-nixos redshift[819]: X request failed: XOpenDisplay
Mar 25 09:48:09 cstrahan-mbp-nixos redshift[819]: Initialization of vidmode failed.
Mar 25 09:48:09 cstrahan-mbp-nixos audit[1]: SERVICE_STOP pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=redshift comm="systemd" exe="/nix/store/hg4b9z89p20l5x08laqcl72pl3vlfkb9-systemd-229/lib/systemd/systemd" hostname=? addr=? terminal=? res=failed'
Mar 25 09:48:09 cstrahan-mbp-nixos systemd[1]: redshift.service: Unit entered failed state.
Mar 25 09:48:09 cstrahan-mbp-nixos systemd[1]: redshift.service: Failed with result 'exit-code'.
Mar 25 09:48:10 cstrahan-mbp-nixos cupsd[846]: CreateProfile failed: org.freedesktop.DBus.Error.ServiceUnknown:The name org.freedesktop.ColorManager was not provided by any .service files
Mar 25 09:48:10 cstrahan-mbp-nixos cupsd[846]: CreateProfile failed: org.freedesktop.DBus.Error.ServiceUnknown:The name org.freedesktop.ColorManager was not provided by any .service files
Mar 25 09:48:10 cstrahan-mbp-nixos cupsd[846]: CreateDevice failed: org.freedesktop.DBus.Error.ServiceUnknown:The name org.freedesktop.ColorManager was not provided by any .service files
Mar 25 09:48:33 cstrahan-mbp-nixos pulseaudio[1052]: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
Mar 25 09:48:33 cstrahan-mbp-nixos pulseaudio[1052]: Failed to open module "module-x11-publish".
Mar 25 09:48:34 cstrahan-mbp-nixos org.freedesktop.Notifications[1024]: (process:1130): GLib-CRITICAL **: g_variant_unref: assertion 'value->ref_count > 0' failed
Mar 25 09:49:20 cstrahan-mbp-nixos mongod.27017[826]: [HostnameCanonicalizationWorker] Failed to obtain address information for hostname cstrahan-mbp-nixos: Name or service not known
```

This seems to be relatively new. In the past couple years of using NixOS, I've only seen this twice in the past couple weeks.

Here are some logs:
- Bad boot: http://sprunge.us/BiDb
- Good bood: http://sprunge.us/VQfK

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14199
