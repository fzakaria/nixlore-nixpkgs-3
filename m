From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS cross-compile support
Date: Wed, 20 Mar 2019 19:24:43 +0000
Message-ID: <4963.c474992816@nixpkgs.nixlore.dev>
In-Reply-To: <4963@nixpkgs.nixlore.dev>
References: <4963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4963#issuecomment-474992816
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to cross compile a NixOS image for ARMv7 on my BeagleBone Green after quite a lot of cross-compilation fixes in `nixpkgs`:
```
<<< Welcome to NixOS 19.09.git.088cecc (armv7l) - ttyO0 >>>

Run `nixos-help` for the NixOS manual.

nixos-on-arm login: root (automatic login)


[root@nixos-on-arm:~]$ 
```
Unfortunately I believe `patchShebangs` or other leakage has occurred since I have x86 stuff in my `/nix/store`. #33956
