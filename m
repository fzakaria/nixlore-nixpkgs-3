From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: bump copybuf, disable utmp/wtmp when not supported (musl)
Date: Tue, 23 Jan 2018 23:33:51 +0000
Message-ID: <34207.rc163411285@nixpkgs.nixlore.dev>
In-Reply-To: <34207.patch.329db7b49053@nixpkgs.nixlore.dev>
References: <34207@nixpkgs.nixlore.dev> <34207.patch.329db7b49053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34207#discussion_r163411285
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -24,6 +24,10 @@ let
>      }
>    '';
>  
> +  libcConfig = lib.optionalString (useMusl || stdenv.cc.libc == "musl") ''

Can do `useMusl ? stdenv.hostPlatform.libc == "musl"` in the arguments and `assert stdenv.hostPlatform.libc == "musl" -> useMusl;` down below?
