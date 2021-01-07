From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add mono support
Date: Thu, 07 Jan 2021 03:36:44 +0000
Message-ID: <88006.rc553091142@nixpkgs.nixlore.dev>
In-Reply-To: <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
References: <88006@nixpkgs.nixlore.dev> <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88006#discussion_r553091142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -38,11 +43,38 @@ in stdenv.mkDerivation rec {
> [...]
> +      outputs = [ "out" ];
> +      installPhase = "mkdir -p $out/bin && cp bin/* $out/bin";
> +    });
> +  in lib.optionalString withMono ''
> +    ${monoGlueGenerator}/bin/godot_server.x11.opt.tools.*.mono --generate-mono-glue modules/mono/glue
> +
> +    # Set a fake HOME for NuGet otherwise it gets denied permission trying to access "/homeless-shelter".
> +    export HOME=$(pwd)/fake-home

```suggestion
    export HOME=$TMP
```
