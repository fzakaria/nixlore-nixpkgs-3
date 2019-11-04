From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] WIP: Windows cross compilation via LLVM
Date: Mon, 04 Nov 2019 22:15:00 +0000
Message-ID: <72366.rc342297906@nixpkgs.nixlore.dev>
In-Reply-To: <72366.rc341861660@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev> <72366.rc341861660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366#discussion_r342297906
X-GitHub-Login: Ericson2314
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

Sorry, I meant `dontUpdateAutotoolsGnuConfigScripts`, which does exist. I we'll only need to add it in a few places.
