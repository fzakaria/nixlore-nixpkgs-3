From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installation over serial via syslinux is unecessarily fiddly
Date: Sun, 24 Mar 2019 08:51:34 +0000
Message-ID: <58198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58198
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing nixos over serial via syslinux is fiddly, because:
* serial terminals aren't enabled by default on all stages
* on the boot stages that do have serial terminals enabled, they use inconsistent bitrates

| Stage | Bitrate |
| ---- | ---- |
| BIOS | 115200 (typically) |
| syslinux | ~38400~ 115200 (fixed in https://github.com/NixOS/nixpkgs/pull/58196)  |
| Linux boot | serial terminal not enabled |
| Linux login | 115200 (see `stty`) |

In practice this means the user must either patch their image, or perform an installation while switching bitrates and adding serial terminals to kernel boot parameters.

We can make this smoother, by enabling serial on all stages, and ensuring they use the same bitrate.

- [x] Change syslinux's bitrate to 115200: **DONE** https://github.com/NixOS/nixpkgs/pull/58196
- [x] Enable kernel serial console by default, by adding `console=tty0 console=ttyS0,115200` to all boot entries.
    * PR pending: https://github.com/NixOS/nixpkgs/pull/91086

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58198
