From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: upower segfaults on 20.03 unless service is enabled
Date: Sat, 14 Mar 2020 04:20:11 +0000
Message-ID: <82529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82529
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On 19.09, a command like `upower -e` works.  

On `20.03beta529.da92e0566d1 (Markhor)`, it segfaults:

```
$ /nix/store/gdb2bg3q3pa20rq68jy8jrhcia5wiggf-upower-0.99.11/bin/upower -e
(upower:12641): libupower-glib-WARNING **: 00:23:01.643: up_client_get_devices failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[1]    12641 segmentation fault (core dumped)  /nix/store/gdb2bg3q3pa20rq68jy8jrhcia5wiggf-upower-0.99.11/bin/upower -e
```
If I set `services.upower.enable = true;` in nixos-config, then it works again.

Running it under GDB does not appear to be too helpful:
```
Thread 1 "upower" received signal SIGSEGV, Segmentation fault.
0x0000000000402598 in main ()
(gdb) where
#0  0x0000000000402598 in main ()
(gdb) backtrace
#0  0x0000000000402598 in main ()
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.24, NixOS, 20.03beta529.da92e0566d1 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(bhipple): `""`
 - channels(root): `"nixos-20.03beta529.da92e0566d1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: upower
# a list of nixos modules affected by the problem
module: upower
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82529
