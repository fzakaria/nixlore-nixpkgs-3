From: "thpham" <thpham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure waagent: 2.0 -> 2.2.36
Date: Sat, 09 Mar 2019 09:18:13 +0000
Message-ID: <56986.rc263992675@nixpkgs.nixlore.dev>
In-Reply-To: <56986.rc263828019@nixpkgs.nixlore.dev>
References: <56986@nixpkgs.nixlore.dev> <56986.rc263828019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56986#discussion_r263992675
X-GitHub-Login: thpham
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

Yes this is to point out this is a new version of the agent. The old main remains only for backward compatibility, but is just calling the new one [waagent](https://github.com/Azure/WALinuxAgent/blob/v2.2.36/bin/waagent).
