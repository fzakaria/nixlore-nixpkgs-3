From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:25 +0000
Message-ID: <543514.rc4735857480@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857480
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065625.wEhoUd11XU2MHRDj6P6_vyHeiFHOh5TrXJNYrQNXijA@z>

> diff --git a/pkgs/by-name/op/openlist/package.nix b/pkgs/by-name/op/openlist/package.nix
> @@ -96,7 +97,10 @@ buildGoModule (finalAttrs: {
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    versionCheckProgramArg = "version";
>  
> -  passthru.updateScript = lib.getExe (callPackage ./update.nix { });
> +  passthru = {
> +    tests = nixosTests.openlist;
> +    updateScript = lib.getExe (callPackage ./update.nix { });
> +  };

`passthru.tests` should be an attribute set of tests:

```suggestion
  passthru = {
    tests = {
      inherit (nixosTests) openlist;
    };
    updateScript = lib.getExe (callPackage ./update.nix { });
  };
```
