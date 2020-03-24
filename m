From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 15:04:30 +0000
Message-ID: <83234.rc397223966@nixpkgs.nixlore.dev>
In-Reply-To: <83234.patch.088b7d4a7ab6@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev> <83234.patch.088b7d4a7ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#discussion_r397223966
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -110,10 +138,41 @@ in buildFHSUserEnv {
>      xorg.libXrender
>    ];
>  
> -  extraInstallCommands = ''
> +  passthru = {
> +    inherit quartus;

Usually this is what's done:

```suggestion
    unwrapped = quartus;
```

See Neovim's derivation for reference.
