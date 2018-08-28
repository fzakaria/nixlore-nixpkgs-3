From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix range assertions on 32 bit Nix
Date: Tue, 28 Aug 2018 22:53:41 +0000
Message-ID: <45722.rc213497810@nixpkgs.nixlore.dev>
In-Reply-To: <45722.patch.442681cc2ae3@nixpkgs.nixlore.dev>
References: <45722@nixpkgs.nixlore.dev> <45722.patch.442681cc2ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45722#discussion_r213497810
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

`isInt` allows any integer, even negative, so this significantly weakens the assertion too much.
You should keep checking for a range with `assertRange` but replace the hardcoded upper bound `4294967295` with the largest positive integer depending on the platform's bitsize.
