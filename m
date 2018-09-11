From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 11 Sep 2018 20:02:57 +0000
Message-ID: <46534.rc216803024@nixpkgs.nixlore.dev>
In-Reply-To: <46534.rc216769477@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev> <46534.rc216769477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r216803024
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -53,12 +53,15 @@ in lib.init bootStages ++ [
>             else buildPackages.gcc;
>  
>        extraNativeBuildInputs = old.extraNativeBuildInputs
> +        ++ lib.optionals
> +             (hostPlatform.isLinux && !buildPlatform.isLinux)
> +             [ buildPackages.patchelf buildPackages.paxctl ]
> +        ++ lib.optional
> +             (let f = p: !p.isx86 || p.libc == "musl"; in f hostPlatform && !(f buildPlatform))

I do want to do this everywhere, but unfortunately I don't see a good way to deduplicate it between `stdenv/linux` and `stdenv/cross` since `stdenv/generic` doesn't get passed whole package sets.

Or...we could just use one of the builtin fetchers to get the new scripts so we don't even need most of nixpkgs :smiling_imp:.
