From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix range assertions on 32 bit Nix
Date: Tue, 28 Aug 2018 22:58:55 +0000
Message-ID: <45722.rc213498914@nixpkgs.nixlore.dev>
In-Reply-To: <45722.rc213497810@nixpkgs.nixlore.dev>
References: <45722@nixpkgs.nixlore.dev> <45722.rc213497810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45722#discussion_r213498914
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-lib.nix b/nixos/modules/system/boot/systemd-lib.nix
> @@ -78,6 +78,10 @@ in rec {
>      optional (badFields != [ ])
>        "Systemd ${group} has extra fields [${concatStringsSep " " badFields}].";
>  
> +  assertInt = name: group: attr:
> +    optional (attr ? ${name} && !isInt attr.${name})
> +      "Systemd ${group} field `${name}' is not an integer";
> +

In this particular case there may be a simpler solution: just check for `isInt` and the lower bound , so you don't have to specify the upper bound.
