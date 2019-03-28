From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Static proot, wafHook cross compilation
Date: Thu, 28 Mar 2019 22:02:35 +0000
Message-ID: <58504.rc270216233@nixpkgs.nixlore.dev>
In-Reply-To: <58504.rc270208618@nixpkgs.nixlore.dev>
References: <58504@nixpkgs.nixlore.dev> <58504.rc270208618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58504#discussion_r270216233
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

Yeah that's right. There might be a benefit to only adding it when you know a script will need to cross execute. But there's not a clean way to do that in Nixpkgs right now.
