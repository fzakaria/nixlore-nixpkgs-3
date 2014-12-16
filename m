From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups 1.7.5 cannot print due to incompatible configuration
Date: Tue, 16 Dec 2014 02:36:35 +0000
Message-ID: <5350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5350
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/b6c9d16bc03368184d713e9bfb9b09ced984aac4/pkgs/misc/cups/default.nix is not compatible with the configuration set up in https://github.com/NixOS/nixpkgs/blob/b6c9d16bc03368184d713e9bfb9b09ced984aac4/nixos/modules/services/printing/cupsd.nix, because cups 1.5's `cupsd.conf` is now split into two files: `cupsd.conf` and `cups-files.conf`.

This are the content's of `/var/log/cups/error_log` (which shouldn't exist) after a `systemctl restart cupsd`:

```
I [16/Dec/2014:03:16:07 +0100] Saving job.cache...
I [16/Dec/2014:03:16:07 +0100] Please move "SystemGroup root wheel" on line 3 of /nix/store/gq801c9rrmcqr0yqslxq9mb5ksxab4g2-cupsd.conf to the /nix/store/cups-files.conf file; this will become an error in a future release.
I [16/Dec/2014:03:16:07 +0100] Listening to 127.0.0.1:631 (IPv4)
I [16/Dec/2014:03:16:07 +0100] Listening to /var/run/cups/cups.sock (Domain)
I [16/Dec/2014:03:16:07 +0100] Please move "ServerRoot /etc/cups" on line 12 of /nix/store/gq801c9rrmcqr0yqslxq9mb5ksxab4g2-cupsd.conf to the /nix/store/cups-files.conf file; this will become an error in a future release.
I [16/Dec/2014:03:16:07 +0100] Please move "ServerBin /nix/store/byn7sr50a2db4jdllw8sk72vkkq6z98x-cups-progs/lib/cups" on line 14 of /nix/store/gq801c9rrmcqr0yqslxq9mb5ksxab4g2-cupsd.conf to the /nix/store/cups-files.conf file; this will become an error in a future release.
I [16/Dec/2014:03:16:07 +0100] Please move "DataDir /nix/store/byn7sr50a2db4jdllw8sk72vkkq6z98x-cups-progs/share/cups" on line 15 of /nix/store/gq801c9rrmcqr0yqslxq9mb5ksxab4g2-cupsd.conf to the /nix/store/cups-files.conf file; this will become an error in a future release.
I [16/Dec/2014:03:16:07 +0100] Please move "AccessLog syslog" on line 19 of /nix/store/gq801c9rrmcqr0yqslxq9mb5ksxab4g2-cupsd.conf to the /nix/store/cups-files.conf file; this will become an error in a future release.
I [16/Dec/2014:03:16:07 +0100] Please move "ErrorLog syslog" on line 20 of /nix/store/gq801c9rrmcqr0yqslxq9mb5ksxab4g2-cupsd.conf to the /nix/store/cups-files.conf file; this will become an error in a future release.
I [16/Dec/2014:03:16:07 +0100] Please move "PageLog syslog" on line 21 of /nix/store/gq801c9rrmcqr0yqslxq9mb5ksxab4g2-cupsd.conf to the /nix/store/cups-files.conf file; this will become an error in a future release.
I [16/Dec/2014:03:16:07 +0100] Please move "TempDir /tmp" on line 23 of /nix/store/gq801c9rrmcqr0yqslxq9mb5ksxab4g2-cupsd.conf to the /nix/store/cups-files.conf file; this will become an error in a future release.
I [16/Dec/2014:03:16:07 +0100] Please move "User cups" on line 29 of /nix/store/gq801c9rrmcqr0yqslxq9mb5ksxab4g2-cupsd.conf to the /nix/store/cups-files.conf file; this will become an error in a future release.
I [16/Dec/2014:03:16:07 +0100] Please move "Group lp" on line 30 of /nix/store/gq801c9rrmcqr0yqslxq9mb5ksxab4g2-cupsd.conf to the /nix/store/cups-files.conf file; this will become an error in a future release.
E [16/Dec/2014:03:16:07 +0100] Unknown directive BrowseOrder on line 33 of /nix/store/gq801c9rrmcqr0yqslxq9mb5ksxab4g2-cupsd.conf.
E [16/Dec/2014:03:16:07 +0100] Unknown directive BrowseAllow on line 34 of /nix/store/gq801c9rrmcqr0yqslxq9mb5ksxab4g2-cupsd.conf.
W [16/Dec/2014:03:16:07 +0100] No limit for Validate-Job defined in policy default and no suitable template found.
W [16/Dec/2014:03:16:07 +0100] No limit for Cancel-Jobs defined in policy default - using Pause-Printer's policy.
W [16/Dec/2014:03:16:07 +0100] No limit for Cancel-My-Jobs defined in policy default - using Send-Document's policy.
W [16/Dec/2014:03:16:07 +0100] No limit for Close-Job defined in policy default - using Send-Document's policy.
W [16/Dec/2014:03:16:07 +0100] No limit for CUPS-Get-Document defined in policy default - using Send-Document's policy.
W [16/Dec/2014:03:16:07 +0100] No JobPrivateAccess defined in policy default - using defaults.
W [16/Dec/2014:03:16:07 +0100] No JobPrivateValues defined in policy default - using defaults.
W [16/Dec/2014:03:16:07 +0100] No SubscriptionPrivateAccess defined in policy default - using defaults.
W [16/Dec/2014:03:16:07 +0100] No SubscriptionPrivateValues defined in policy default - using defaults.
I [16/Dec/2014:03:16:07 +0100] Remote access is disabled.
I [16/Dec/2014:03:16:07 +0100] Loaded configuration file "/nix/store/gq801c9rrmcqr0yqslxq9mb5ksxab4g2-cupsd.conf"
E [16/Dec/2014:03:16:07 +0100] Unable to change ownership of "/nix/store" - Read-only file system
E [16/Dec/2014:03:16:07 +0100] Unable to create directory "/nix/store/ppd" - Read-only file system
I [16/Dec/2014:03:16:07 +0100] Using default TempDir of /var/spool/cups/tmp...
I [16/Dec/2014:03:16:07 +0100] Configured for up to 100 clients.
I [16/Dec/2014:03:16:07 +0100] Allowing up to 100 client connections per host.
I [16/Dec/2014:03:16:07 +0100] Using policy "default" as the default.
I [16/Dec/2014:03:16:07 +0100] Full reload is required.
I [16/Dec/2014:03:16:07 +0100] Loaded MIME database from "/nix/store/39msbqgfkk2q7vj5fn92gfg1nf4g0921-cups-1.7.5/share/cups/mime" and "/nix/store": 98 types, 3 filters...
I [16/Dec/2014:03:16:07 +0100] Loading job cache file "/var/cache/cups/job.cache"...
I [16/Dec/2014:03:16:07 +0100] Full reload complete.
I [16/Dec/2014:03:16:07 +0100] Cleaning out old files in "/var/spool/cups/tmp".
I [16/Dec/2014:03:16:07 +0100] Cleaning out old files in "/var/cache/cups".
I [16/Dec/2014:03:16:07 +0100] Listening to 127.0.0.1:631 on fd 8...
I [16/Dec/2014:03:16:07 +0100] Listening to /var/run/cups/cups.sock:631 on fd 9...
I [16/Dec/2014:03:16:07 +0100] Resuming new connection processing...
```

There is a quick&dirty patch, that allowed me to print again: https://github.com/4z3/nixpkgs/commit/dde0fb988a00cd0691c39734f72563b16d6d0edf

I haven't made a pull request, because I also have some issues with foomatic-rip requiring `/bin/bash` (which I couldn't track down and "fixed" with `ln -s...`...):

```
Dec 16 03:30:55 wu cupsd[23967]: [Job 89] foomatic-rip version 1.0.61 running...
[...]
Dec 16 03:30:55 wu cupsd[23967]: [Job 89] Parameter Summary
Dec 16 03:30:55 wu cupsd[23967]: [Job 89] -----------------
Dec 16 03:30:55 wu cupsd[23967]: [Job 89] Spooler: cups
Dec 16 03:30:55 wu cupsd[23967]: [Job 89] Printer: lp1
Dec 16 03:30:55 wu cupsd[23967]: [Job 89] Shell: /bin/bash
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5350
