From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Static proot, wafHook cross compilation
Date: Thu, 28 Mar 2019 21:35:53 +0000
Message-ID: <58504.rc270208618@nixpkgs.nixlore.dev>
In-Reply-To: <58504.patch.3d60a00c6370@nixpkgs.nixlore.dev>
References: <58504@nixpkgs.nixlore.dev> <58504.patch.3d60a00c6370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58504#discussion_r270208618
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6366,7 +6366,11 @@ in
>    waf = callPackage ../development/tools/build-managers/waf { python = python3; };
>    wafHook = makeSetupHook {
>      deps = [ python ];
> -    substitutions = { inherit waf; };
> +    substitutions = {
> +      inherit waf;
> +      crossFlags = lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform)
> +        ''--cross-compile "--cross-execute=${stdenv.targetPlatform.emulator pkgs}"'';

Note that this is pretty expensive to build. I'm not sure if waf is used enough for it to a problem though. I think it's okay since all waf scripts support it (not all need it though).
