From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] (compilers): add version and pname
Date: Fri, 25 Oct 2019 20:09:01 +0000
Message-ID: <67284.rc339219851@nixpkgs.nixlore.dev>
In-Reply-To: <67284.patch.e158e113a6b7@nixpkgs.nixlore.dev>
References: <67284@nixpkgs.nixlore.dev> <67284.patch.e158e113a6b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67284#discussion_r339219851
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -119,14 +119,15 @@ let version = "8.3.0";
>              "--disable-decimal-float" # No final libdecnumber (it may work only in 386)
>          ]));
>      stageNameAddon = if crossStageStatic then "-stage-static" else "-stage-final";
> -    crossNameAddon = if targetPlatform != hostPlatform then "-${targetPlatform.config}" + stageNameAddon else "";
> +    crossNameAddon = if targetPlatform != hostPlatform then "${targetPlatform.config}" + stageNameAddon + "-" else "";

```suggestion
    crossNameAddon = if targetPlatform != hostPlatform then "${targetPlatform.config}${stageNameAddon}-" else "";
```
for consistency with `gcc7`
