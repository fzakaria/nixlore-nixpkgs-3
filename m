From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mighttpd2: add service
Date: Tue, 16 Jan 2018 20:10:38 +0000
Message-ID: <33911.rc161873081@nixpkgs.nixlore.dev>
In-Reply-To: <33911.patch.356eeb0d4fd6@nixpkgs.nixlore.dev>
References: <33911@nixpkgs.nixlore.dev> <33911.patch.356eeb0d4fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33911#discussion_r161873081
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/mighttpd2.nix b/nixos/modules/services/web-servers/mighttpd2.nix
> @@ -0,0 +1,130 @@
> [...]
> +        AmbientCapabilities = "cap_net_bind_service";
> +        CapabilityBoundingSet = "cap_net_bind_service";
> +      };
> +    };
> +
> +    users.extraUsers.mighttpd2 = {
> +      group = "mighttpd2";
> +      uid = config.ids.uids.mighttpd2;

Neither the uid nor the gid appear to be defined in nixos/modules/misc/ids.nix

I think you should add these. :)
