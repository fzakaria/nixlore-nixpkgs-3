From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure waagent: 2.0 -> 2.2.36
Date: Sat, 28 Nov 2020 05:03:23 +0000
Message-ID: <56986.rc531876397@nixpkgs.nixlore.dev>
In-Reply-To: <56986.rc263828019@nixpkgs.nixlore.dev>
References: <56986@nixpkgs.nixlore.dev> <56986.rc263828019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56986#discussion_r531876397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
> @@ -23,21 +24,23 @@ let
> [...]
>        substituteInPlace config/99-azure-product-uuid.rules \
>            --replace /bin/chmod "${coreutils}/bin/chmod"
>        mkdir -p $out/lib/udev/rules.d
>        cp config/*.rules $out/lib/udev/rules.d
>  
>        mkdir -p $out/bin
> -      cp waagent $out/bin/
> +      cp bin/waagent2.0 $out/bin/waagent

```suggestion
      cp bin/waagent2.0 $out/bin/waagent2.0
```
