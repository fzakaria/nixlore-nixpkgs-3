From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure waagent: 2.0 -> 2.2.36
Date: Sat, 09 Mar 2019 13:14:33 +0000
Message-ID: <56986.rc263998823@nixpkgs.nixlore.dev>
In-Reply-To: <56986.rc263828019@nixpkgs.nixlore.dev>
References: <56986@nixpkgs.nixlore.dev> <56986.rc263828019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56986#discussion_r263998823
X-GitHub-Login: infinisil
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

But shouldn't we also call it `waagent2.0` then? If upstream names it that we should do so too, unless I'm missing something
