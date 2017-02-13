From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking.bonds: add support for arbitrary driverOptions
Date: Mon, 13 Feb 2017 11:47:55 +0000
Message-ID: <22388.rc100776673@nixpkgs.nixlore.dev>
In-Reply-To: <22388.rc99233337@nixpkgs.nixlore.dev>
References: <22388@nixpkgs.nixlore.dev> <22388.rc99233337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22388#discussion_r100776673
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -288,10 +301,11 @@ in
>  
>                echo "Creating new bond ${n}..."
>                ip link add name "${n}" type bond \
> -                ${optionalString (v.mode != null) "mode ${toString v.mode}"} \
> -                ${optionalString (v.miimon != null) "miimon ${toString v.miimon}"} \
> -                ${optionalString (v.xmit_hash_policy != null) "xmit_hash_policy ${toString v.xmit_hash_policy}"} \
> -                ${optionalString (v.lacp_rate != null) "lacp_rate ${toString v.lacp_rate}"}
> +              ${let opts = (mapAttrs (const toString)

Yeah, it’s like that because otherwise the first line will be indented by two spaces more (since it starts with two spaces already).
