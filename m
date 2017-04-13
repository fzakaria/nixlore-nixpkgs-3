From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "No layout section was found in the file: '/etc/X11/xorg.conf'" when running `aticonfig`
Date: Thu, 13 Apr 2017 13:20:39 +0000
Message-ID: <24873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24873
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running the `aticonfig --od-getclocks` command to view the current load on the GPU, this fails with the following output:

```
$ aticonfig --od-getclocks
No layout section was found in the file: '/etc/X11/xorg.conf'.
Please run 'aticonfig --initial' first or modify your configuration file manually and run aticonfig again.
/run/current-system/sw/bin/aticonfig: parsing the command-line failed.
```

The mentioned file doesn't exist:

```
$ ls /etc/X11/xorg.conf
ls: cannot access '/etc/X11/xorg.conf': No such file or directory
```

Presumably, this is because Xorg configuration is managed differently on NixOS.

### Steps to reproduce

1. Use proprietary AMD drivers
2. Run `aticonfig --od-getclocks`

## Technical details

* System: 16.09.1836.067e66a (Flounder)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: 16.09.1932.f2bde3c7df

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24873
