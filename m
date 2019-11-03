From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] WIP: Windows cross compilation via LLVM
Date: Sun, 03 Nov 2019 16:58:23 +0000
Message-ID: <72366.rc341861660@nixpkgs.nixlore.dev>
In-Reply-To: <72366.patch.b856ef7c48e5@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev> <72366.patch.b856ef7c48e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366#discussion_r341861660
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -66,7 +66,7 @@ in lib.init bootStages ++ [
>               (hostPlatform.isLinux && !buildPlatform.isLinux)
>               [ buildPackages.patchelf ]
>          ++ lib.optional
> -             (let f = p: !p.isx86 || p.libc == "musl" || p.libc == "wasilibc" || p.isiOS; in f hostPlatform && !(f buildPlatform))
> +             (let f = p: !p.isx86 || p.libc == "musl" || p.libc == "wasilibc" || p.isiOS || p.isWindows; in f hostPlatform && !(f buildPlatform))

I was wondering if we should just set this to `stdenv.hostPlatform != stdenv.buildPlatform`. It very rarely hurts anything (there could be some weird custom gnuconfig changes that break) to set it, we mostly just need it for weird platforms though.
