From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11: 2019-07-29
Date: Wed, 31 Jul 2019 10:25:58 +0000
Message-ID: <65575.c516791724@nixpkgs.nixlore.dev>
In-Reply-To: <65575@nixpkgs.nixlore.dev>
References: <65575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65575#issuecomment-516791724
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes for 390.129:
```
Improved nvidia-bug-report.sh to grab the output of the `vulkaninfo` command when it is available.
Updated nvidia-bug-report.sh to search the systemd journal for gdm-x-session logs.
Added support to nvidia-installer for systems which provide ncurses libraries supporting the ncurses widechar ABI only.
Updated nvidia-installer to avoid problems with commands whose proper functionality may be dependent on system localization (e.g. via the LANG environment variable.) For example, some kernel configurations may produce unusable kernel modules if LANG is set to a language other than English.
Updated nvidia-installer for better compatibility with ncurses when libncurses.so.6 exposes the ncurses reentrant ABI, such as on openSUSE Leap 15 and SUSE Linux Enterprise 15.
```

Changes for 430.40:
```
Added support for the following GPUs:
GeForce RTX 2080 SUPER
Quadro RTX 3000 with Max-Q Design
Fixed a driver installation failure in Linux kernel configurations with CONFIG_HOTPLUG_CPU.
Updated nvidia-bug-report.sh to search the systemd journal for gdm-x-session logs.
Added support to nvidia-installer for systems which provide ncurses libraries supporting the ncurses widechar ABI only.
```

There are some changes to the installer script, but it is not used here.

LGTM :+1:
