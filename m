From: "dunn" <dunn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild: adding a space to time.timeZone breaks NixOS
Date: Thu, 03 Nov 2016 01:39:52 +0000
Message-ID: <20115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20115
X-GitHub-Login: dunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

An invalid timezone value can cause NixOS to crash.

### Steps to reproduce

1. Add `time.timeZone = "America/Los Angeles"` to `/etc/nixos/configuration.nix`
2. `nixos-rebuild switch`

The window manager will crash if it is running, and in three out of four attempts to reproduce, the system will become unresponsive.  After doing a hard reboot, starting up with the default configuration will cause systemd to freeze:
```
[ 12.725406 ] systemd[1456]: Failed to execute /etc/systemd/system-generators/cpufreq.service: Permission denied
.... # many more like the above
[ 13.110838 ] systemd[1]: Failed to load default target: No such file or directory
[ 13.110960 ] systemd[1]: Failed to load rescue target: No such file or directory
[!!!!!!] Failed to load rescue target, freezing.
[ 13.111562 ] systemd[1]: Freezing execution
```

Recovering the system requires booting into a previous configuration.

## Technical details

* System: `16.09.892.cc29d3d (Flounder)`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `"16.09.892.cc29d3d"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20115
