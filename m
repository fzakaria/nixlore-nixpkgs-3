From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor module improvements
Date: Thu, 19 Mar 2020 19:55:40 +0000
Message-ID: <82751.c601386275@nixpkgs.nixlore.dev>
In-Reply-To: <82751@nixpkgs.nixlore.dev>
References: <82751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82751#issuecomment-601386275
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`_module` still is used by `nixpkgs/eval-config.nix`.

 * https://github.com/NixOS/nixpkgs/blob/2719f569d212291379a6c3d48eefcd83db21a867/nixos/lib/eval-config.nix#L50
 * https://github.com/NixOS/nixpkgs/blob/2719f569d212291379a6c3d48eefcd83db21a867/nixos/lib/eval-config.nix#L72

This ends up breaking the Mobile NixOS eval.

The current implementation has a copy of that file, but I just tried locally with an import re-using the one from Nixpkgs and it fails the same way:

```
trace: **********************************
trace: * Evaluating device: qemu-x86_64 *
trace: **********************************
trace: WARNING: evaluation includes ./local.nix
error: attribute '_module' missing, at /Users/samuel/Projects/mobile-nixos/nixpkgs/nixos/lib/eval-config.nix:72:12
(use '--show-trace' to show detailed location information)
```

I'll be coming soon with better repro info and a deeper investigation.
