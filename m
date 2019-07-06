From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd confinement tries to create /usr directory and logs an error
Date: Sat, 06 Jul 2019 19:36:40 +0000
Message-ID: <64392.c508949044@nixpkgs.nixlore.dev>
In-Reply-To: <64392@nixpkgs.nixlore.dev>
References: <64392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64392#issuecomment-508949044
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

. Systemd logs from which line in the systemd source code an journal message comes from! how convenient!  (with `journalctl --output=json`)

journalctl output
```json
{
  "__CURSOR": "s=5aa172bab0cd4cb6a604452750b70f8e;i=a9e;b=c423c5d3cbe24067b8066371104a189f;m=13b90f7a7;t=58d07ab9521ff;x=4bb0c0535b7034ac",
  "__REALTIME_TIMESTAMP": "1562438966518271",
  "__MONOTONIC_TIMESTAMP": "5294323623",
  "_BOOT_ID": "c423c5d3cbe24067b8066371104a189f",
  "_MACHINE_ID": "d8eae2e7007941a391362c92ffa738d7",
  "_HOSTNAME": "t430s",
  "SYSLOG_FACILITY": "3",
  "SYSLOG_IDENTIFIER": "systemd",
  "_UID": "0",
  "_GID": "0",
  "_SYSTEMD_SLICE": "system.slice",
  "_TRANSPORT": "journal",
  "_EXE": "/nix/store/dz4mrfbjjlzj8g9j66nmkrzvny40pzcc-systemd-239.20190219/lib/systemd/systemd",
  "_CAP_EFFECTIVE": "3fffffffff",
  "PRIORITY": "3",
  "CODE_FILE": "../src/shared/base-filesystem.c",
  "CODE_LINE": "102",
  "CODE_FUNC": "base_filesystem_create",
  "ERRNO": "30",
  "MESSAGE": "Failed to create directory at /nix/store/4pddxxlhqpphm1dq63imiqgwaqnb71rd-flopsewops-chroot/usr: Read-only file system",
  "_COMM": "(ps-start)",
  "_CMDLINE": "(ps-start)",
  "_SYSTEMD_CGROUP": "/system.slice/flopsewops.service",
  "_SYSTEMD_UNIT": "flopsewops.service",
  "_PID": "13758",
  "_SYSTEMD_INVOCATION_ID": "ad93bfdcb0db4b5fa914a030959fcdd0",
  "_SOURCE_REALTIME_TIMESTAMP": "1562438966518263"
}
```
The code that causes the log message is : https://github.com/systemd/systemd/blob/c6134d3e2f1d1d17b32b6e06556cd0c5429bc78a/src/core/namespace.c#L1430-L1432

It tries to create a 'base filesystem' when `RootDirectory` or `RootImage` is set but ignores the error if it can't.    However, not all of the `base_filesystem` paths really make sense in NixOS. Perhaps we should patch our fork of systemd so that it doesn't try to create all these 'useless' paths.

https://github.com/systemd/systemd/blob/ad2d50f84025ab1df3b05a6a28877763c17bc972/src/shared/base-filesystem.c#L30-L45
```
      { "bin",      0, "usr/bin\0",                  NULL },
        { "lib",      0, "usr/lib\0",                  NULL },
        { "root",  0755, NULL,                         NULL, true },
        { "sbin",     0, "usr/sbin\0",                 NULL },
        { "usr",   0755, NULL,                         NULL },
        { "var",   0755, NULL,                         NULL },
        { "etc",   0755, NULL,                         NULL },
        { "proc",  0755, NULL,                         NULL, true },
        { "sys",   0755, NULL,                         NULL, true },
        { "dev",   0755, NULL,                         NULL, true },
#if defined(__i386__) || defined(__x86_64__)
        { "lib64",    0, "usr/lib/x86_64-linux-gnu\0"
"usr/lib64\0", "ld-linux-x86-64.so.2" },
```
