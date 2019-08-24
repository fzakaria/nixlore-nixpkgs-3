From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stig: init at 0.10.1a0
Date: Sat, 24 Aug 2019 15:42:02 +0000
Message-ID: <67233.rc317365567@nixpkgs.nixlore.dev>
In-Reply-To: <67233.rc317353914@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev> <67233.rc317353914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233#discussion_r317365567
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16951,6 +16951,8 @@ in
>  
>    starship = callPackage ../tools/misc/starship { };
>  
> +  stig = callPackage ../applications/networking/p2p/stig { python = python3; };

I wasn't by any means trying to be too critical. it's just seems to me, that as for the 2nd TODO item in [`@domenkozar`'s first comment in that issue](https://github.com/NixOS/nixpkgs/issues/18185#issue-174489897), it'll be easier to spot packages that use python3 by default and that need no `python = python3` by looking at a single file - `pkgs/top-level/all-packages.nix`.

What will happen when Python 4 will be out? Assuming (hopefully) it won't include any breaking changes for Python 3 programs, we will be able to switch easily to it for all packages that use just `python`.

I assume this is very much out of scope for this review. I'm just thinking out loud, and TBH, I didn't read every comment in [that Python 3 migration issue](https://github.com/NixOS/nixpkgs/issues/18185). If the policy is to use `python3` in packages' expressions, then I'll use that. I've had a similar discussion in my [PR for improving `sequoia`](https://github.com/NixOS/nixpkgs/pull/65724#discussion_r310132597) but there we used eventually the `python* = python3*` scheme in the `pkgs/top-level/` files.
