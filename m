From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scripted-networking: use udev to configure link MACAddress and MTUBytes
Date: Tue, 19 May 2020 06:24:35 +0000
Message-ID: <88032.rc427056752@nixpkgs.nixlore.dev>
In-Reply-To: <88032.patch.822918df4cec@nixpkgs.nixlore.dev>
References: <88032@nixpkgs.nixlore.dev> <88032.patch.822918df4cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88032#discussion_r427056752
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -298,7 +276,7 @@ let
>              bindsTo = deps ++ optional v.rstp "mstpd.service";
>              partOf = [ "network-setup.service" ] ++ optional v.rstp "mstpd.service";
>              after = [ "network-pre.target" ] ++ deps ++ optional v.rstp "mstpd.service"
> -              ++ concatMap (i: [ "network-addresses-${i}.service" "network-link-${i}.service" ]) v.interfaces;
> +              ++ concatMap (i: [ "network-addresses-${i}.service" ]) v.interfaces;

This can just be a `map` now
