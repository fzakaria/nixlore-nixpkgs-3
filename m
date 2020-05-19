From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scripted-networking: use udev to configure link MACAddress and MTUBytes
Date: Tue, 19 May 2020 06:25:04 +0000
Message-ID: <88032.rc427056954@nixpkgs.nixlore.dev>
In-Reply-To: <88032.patch.822918df4cec@nixpkgs.nixlore.dev>
References: <88032@nixpkgs.nixlore.dev> <88032.patch.822918df4cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88032#discussion_r427056954
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -427,7 +405,7 @@ let
>              bindsTo = deps;
>              partOf = [ "network-setup.service" ];
>              after = [ "network-pre.target" ] ++ deps
> -              ++ concatMap (i: [ "network-addresses-${i}.service" "network-link-${i}.service" ]) v.interfaces;
> +              ++ concatMap (i: [ "network-addresses-${i}.service" ]) v.interfaces;

`map`
