From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ddclient: Cannot create file '/var/cache/...'. (Read-only file system)
Date: Sun, 14 Oct 2018 19:17:17 +0000
Message-ID: <48432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48432
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In NixOS 18.09, I presume since commit 642c8a8d8dae5047d5020578d36558a3dea465ce, ddclient fails to create its cache file and dies with error. I think some of the protections by DynamicUser= must be loosened (add ReadWritePaths="/var/cache/ddclient"?).

```
● ddclient.service - Dynamic DNS Client
   Loaded: loaded (/nix/store/5jnm80x02m5hh185ah277idsfv62fmwm-unit-ddclient.service/ddclient.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sun 2018-10-14 21:00:25 CEST; 7min ago
  Process: 8700 ExecStart=/nix/store/rj5bwqqzj9753j43690xk2j2c4b8bbrv-perl5.28.0-ddclient-3.8.3/bin/ddclient -file /run/ddclient/ddclient.conf (code=exited, status=1/FAILURE)
  Process: 8699 ExecStartPre=/nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/install -m666 /var/lib/ddclient/secrets/ddclient.conf /run/ddclient/ddclient.conf (code=exited, status=0/SUCCESS)
 Main PID: 8700 (code=exited, status=1/FAILURE)

Oct 14 21:00:11 mini systemd[1]: Starting Dynamic DNS Client...
Oct 14 21:00:11 mini ddclient[8700]: stat() on closed filehandle FD at /nix/store/rj5bwqqzj9753j43690xk2j2c4b8bbrv-perl5.28.0-ddclient-3.8.3/bin/ddclient line 1067.
Oct 14 21:00:11 mini ddclient[8700]: Use of uninitialized value $mode in bitwise and (&) at /nix/store/rj5bwqqzj9753j43690xk2j2c4b8bbrv-perl5.28.0-ddclient-3.8.3/bin/ddclient line 1068.
Oct 14 21:00:11 mini ddclient[8700]: readline() on closed filehandle FD at /nix/store/rj5bwqqzj9753j43690xk2j2c4b8bbrv-perl5.28.0-ddclient-3.8.3/bin/ddclient line 1080.
Oct 14 21:00:25 mini ddclient[8700]: WARNING:  file /run/ddclient/ddclient.conf: file /run/ddclient/ddclient.conf must be accessible only by its owner.
Oct 14 21:00:25 mini ddclient[8700]: WARNING:  file /var/cache/ddclient/ddclient.cache: Cannot open file '/var/cache/ddclient/ddclient.cache'. (Permission denied)
Oct 14 21:00:25 mini ddclient[8700]: SUCCESS:  updating @: good: IP address set to [...]
Oct 14 21:00:25 mini ddclient[8700]: SUCCESS:  updating cgit: good: IP address set to [...]
Oct 14 21:00:25 mini ddclient[8700]: SUCCESS:  updating gitweb: good: IP address set to [...]
Oct 14 21:00:25 mini ddclient[8700]: SUCCESS:  updating www: good: IP address set to [...]
Oct 14 21:00:25 mini ddclient[8700]: FATAL:    Cannot create file '/var/cache/ddclient/ddclient.cache'. (Read-only file system)
Oct 14 21:00:25 mini systemd[1]: ddclient.service: Main process exited, code=exited, status=1/FAILURE
Oct 14 21:00:25 mini systemd[1]: ddclient.service: Failed with result 'exit-code'.
Oct 14 21:00:25 mini systemd[1]: Failed to start Dynamic DNS Client.
```


### Steps to reproduce
* Enable ddclient: ```services.ddclient = { enable = true; configFile = "/path/to/ddclient.conf"; };``` and ```sudo nixos-rebuild test```.
* See error: ```systemctl status ddclient -n100```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.821.4dd9cd3f69e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(bfo): `""`
 - channels(root): `"nixos-18.09.821.4dd9cd3f69e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48432
