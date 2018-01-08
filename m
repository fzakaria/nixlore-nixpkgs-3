From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: Don't add host-suffix to fixed-output derivations names
Date: Mon, 08 Jan 2018 07:07:11 +0000
Message-ID: <33589.rc160082800@nixpkgs.nixlore.dev>
In-Reply-To: <33589.patch.218d4dc154fa@nixpkgs.nixlore.dev>
References: <33589@nixpkgs.nixlore.dev> <33589.patch.218d4dc154fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33589#discussion_r160082800
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -131,9 +132,19 @@ rec {
> [...]
> -            ("-" + stdenv.hostPlatform.config);
> +          name =
> +            let
> +              # Fixed-output derivations like source tarballs shouldn't get a
> +              # host suffix. See #32986.
> +              isHostSensitive =
> +                stdenv.hostPlatform != stdenv.buildPlatform &&
> +                (builtins.length buildInputs != 0 ||

Ah so this part isn't actually true. Say we are building `compiler-rt`; it run-time depends on nothing, but cares about the host platform as much as any other platform.

In that thread, I instead meant that separately we should do a check like:
```nix
let
  fixedOutputDrv = args ? outputHash;
  noNonNativeDeps = builtins.length (depsBuildTarget ++ depsBuildTargetPropagated
                                  ++ depsHostHost ++ depsHostHostPropagated
                                  ++ buildInputs ++ propagatedBuildInputs
                                  ++ depsTargetTarget ++ depsTargetTargetPropagated) == 0;
in
assert fixedOutputDrv -> noNonNativeDeps;
```
