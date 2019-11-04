From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] WIP: Windows cross compilation via LLVM
Date: Mon, 04 Nov 2019 17:00:53 +0000
Message-ID: <72366.rc342160851@nixpkgs.nixlore.dev>
In-Reply-To: <72366.rc341861660@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev> <72366.rc341861660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366#discussion_r342160851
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

I don’t think it’s necessary for native. Besides costing a mass rebuild, it also could break some custom scripts.
