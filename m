From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scripted-networking: use udev to configure link MACAddress and MTUBytes
Date: Tue, 19 May 2020 06:23:43 +0000
Message-ID: <88032.rc427056442@nixpkgs.nixlore.dev>
In-Reply-To: <88032.patch.822918df4cec@nixpkgs.nixlore.dev>
References: <88032@nixpkgs.nixlore.dev> <88032.patch.822918df4cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88032#discussion_r427056442
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -54,7 +54,16 @@ let
>      };
>  
>    normalConfig = {
> -
> +    systemd.network.links = let
> +      createNetworkLink = i: nameValuePair "40-${i.name}" {
> +        matchConfig.OriginalName = i.name;

Is this the right behaviour for when users rename their links using udev rules? I'd expect `networking.interfaces.custom.mtu = 1400` to work if I have a rule renaming some interface to "custom", and I think that would have worked with the old script way?
