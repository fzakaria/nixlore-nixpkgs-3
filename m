From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable musl support for ebtables
Date: Fri, 23 Nov 2018 10:13:12 +0000
Message-ID: <50242.rc235894256@nixpkgs.nixlore.dev>
In-Reply-To: <50242.patch.bce97459657a@nixpkgs.nixlore.dev>
References: <50242@nixpkgs.nixlore.dev> <50242.patch.bce97459657a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50242#discussion_r235894256
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14143,7 +14143,7 @@ with pkgs;
>  
>    lightum = callPackage ../os-specific/linux/lightum { };
>  
> -  ebtables = callPackage ../os-specific/linux/ebtables { };
> +  ebtables = callPackage ../os-specific/linux/ebtables { enableStatic = stdenv.hostPlatform.isMusl; };

I would move the default inside the package itself

```
{
  ...
  enableStatic = stdenv.hostPlatform.isMusl
}
```

Otherwise people might miss the override from `all-packages.nix`
