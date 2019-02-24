From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sun, 24 Feb 2019 05:22:52 +0000
Message-ID: <56227.rc259604085@nixpkgs.nixlore.dev>
In-Reply-To: <56227.patch.5a455a58aae1@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.patch.5a455a58aae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r259604085
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -50,22 +50,42 @@ in let
> [...]
>      // args.localSystem);
>  
>    crossSystem = if crossSystem0 == null then localSystem
>                  else lib.systems.elaborate crossSystem0;
>  
> +  configEval = lib.evalModules {
> +    modules = [
> +      (import ./config.nix)

Same as `modules = [ ./config.nix ... `
