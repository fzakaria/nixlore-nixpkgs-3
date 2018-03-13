From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.2 -> 1.6.3
Date: Tue, 13 Mar 2018 10:00:43 +0000
Message-ID: <36865.rc174071808@nixpkgs.nixlore.dev>
In-Reply-To: <36865@nixpkgs.nixlore.dev>
References: <36865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36865#discussion_r174071808
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -196,37 +189,24 @@ in
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
>        serviceConfig = {
> -        Type = "forking";
> -        User = "mosquitto";
> -        Group = "mosquitto";
> +        DynamicUser = true;

Right with the new systemd it automatically chown everything on start.
