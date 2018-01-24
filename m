From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: bump copybuf, disable utmp/wtmp when not supported (musl)
Date: Wed, 24 Jan 2018 00:22:39 +0000
Message-ID: <34207.rc163422449@nixpkgs.nixlore.dev>
In-Reply-To: <34207.rc163411285@nixpkgs.nixlore.dev>
References: <34207@nixpkgs.nixlore.dev> <34207.rc163411285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34207#discussion_r163422449
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -24,6 +24,10 @@ let
>      }
>    '';
>  
> +  libcConfig = lib.optionalString (useMusl || stdenv.cc.libc == "musl") ''

d'oh! Changed is last minute--locally I have `stdenv.isMusl` O:) which is slated to at least become `hostPlatform.isMusl` (and similar) but I haven't done so yet O:).

Will fix, thank you!

(FWIW some form of `isMusl` and `isGlibc` would prevent this sort of mistake, since it would fail to evaluate if typo or whatnot O:))

But that's not what this PR is about!
