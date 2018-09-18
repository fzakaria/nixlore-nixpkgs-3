From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] misc pkgs: various cross fixes in preparation for darwin->linux for 18.09
Date: Tue, 18 Sep 2018 20:03:10 +0000
Message-ID: <46858.rc218574894@nixpkgs.nixlore.dev>
In-Reply-To: <46858.rc218574640@nixpkgs.nixlore.dev>
References: <46858@nixpkgs.nixlore.dev> <46858.rc218574640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46858#discussion_r218574894
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -324,7 +326,8 @@ in
>  
>        extraNativeBuildInputs = [ prevStage.patchelf prevStage.paxctl ] ++
>          # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
> -        lib.optional (!localSystem.isx86) prevStage.updateAutotoolsGnuConfigScriptsHook;
> +        lib.optional (!localSystem.isx86 || localSystem.libc == "musl")
> +        prevStage.updateAutotoolsGnuConfigScriptsHook;

@matthewbauer I would always do it on all platforms, but that's a mass rebuild on hydra-cached platforms. I'm taking advantage of MUSL's tier-n+1 status to do this right on master :D.
