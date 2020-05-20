From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scripted-networking: use udev to configure link MACAddress and MTUBytes
Date: Wed, 20 May 2020 13:50:38 +0000
Message-ID: <88032.rc428027499@nixpkgs.nixlore.dev>
In-Reply-To: <88032.rc427056442@nixpkgs.nixlore.dev>
References: <88032@nixpkgs.nixlore.dev> <88032.rc427056442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88032#discussion_r428027499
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

Yes, I like the release notes suggestion, though it should presumably refer to the nixos options and not systemd.link directly.
