From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Monitors do not wake up from sleep with nouveau and kernels 4.9 and 4.10
Date: Thu, 02 Mar 2017 08:06:34 +0000
Message-ID: <23384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23384
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm logging this in here for tracking purposes.

With kernels 4.9 and 4.10, nouveau throws errors in the journal and makes it impossible to wake up monitors that have gone to sleep. They happens after either regular suspend/resume or at times simply if the screenlocker kicks in which case the screenlocker is still showing, but there is no way to interact with it. Sometimes it is possible to ssh in to run "loginctl unlock-sessions" and other times not.

The error in the journal:

```
nouveau 0000:01:00.0: fifo: PBDMA0: 04000000 [ACQUIRE] ch 2 [003fa63000 X[1056]] subc 0 mthd 0000 data 00000000
```

There is an upstream bug that matches: https://bugs.freedesktop.org/show_bug.cgi?id=99900

### Steps to reproduce

1) run nixos-unstable
2) use nouveau
3) wait for monitors to enter power-save mode

## Hardware

- self-built desktop
- ```01:00.0 VGA compatible controller: NVIDIA Corporation GK107 [GeForce GTX 650] (rev a1)```
- Intel(R) Core(TM) i5-4670K CPU @ 3.40GHz
- Asus Z97-PRO motherboard

## Technical details

* NixOS: 17.03.git.598b9810c3M (Gorilla)
* Nix: nix-env (Nix) 1.11.6
* nixpkgs: 17.03.git.598b9810c3M

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23384
