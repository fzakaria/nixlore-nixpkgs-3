From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Mon, 14 Dec 2026 08:32:32 +0000
Message-ID: <578640.rc4910128612@nixpkgs.nixlore.dev>
In-Reply-To: <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4910128612
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214083232.-x1ktKIjfcaz8pNsH2R4nnvfNbYAw0wIhlLFSim9_1I@z>

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,153 @@
> [...]
> +        runHook postInstall
> +      '';
> +
> +      dontFixup = true;
> +
> +      outputHashMode = "recursive";
> +      outputHash = finalAttrs.hash;
> +      outputHashAlgo = if finalAttrs.hash == "" then "sha256" else null;

This avoids hard-coding the default hash algorithm.
The let-in block is a small optimisation to cache the `finalAttrs.hash` attribute lookup.

```suggestion
      outputHash =
        let
          inherit (finalAttrs) hash;
        in
        if hash == "" then lib.fakeHash else hash;
```
