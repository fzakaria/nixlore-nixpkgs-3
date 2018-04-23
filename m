From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (hitch + nixos/services/hitch): (init at 1.4.8)
Date: Mon, 23 Apr 2018 09:23:35 +0000
Message-ID: <39358.rc183327065@nixpkgs.nixlore.dev>
In-Reply-To: <39358.patch.bb73d043e70e@nixpkgs.nixlore.dev>
References: <39358@nixpkgs.nixlore.dev> <39358.patch.bb73d043e70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39358#discussion_r183327065
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -306,6 +306,7 @@
>        monero = 287;
>        ceph = 288;
>        duplicati = 289;
> +      hitch = 290;

it seems to me that hitch does not carry a lot of runtime state and all files are chowned on startup. In that case static uid/gid can be removed and nixos will use dynamic ones.
