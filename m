From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: restart dispatcher when nameservers change
Date: Thu, 16 Apr 2020 06:18:44 +0000
Message-ID: <85328.rc409307362@nixpkgs.nixlore.dev>
In-Reply-To: <85328.patch.5de2e7801688@nixpkgs.nixlore.dev>
References: <85328@nixpkgs.nixlore.dev> <85328.patch.5de2e7801688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85328#discussion_r409307362
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -451,7 +451,7 @@ in {
>  
>      systemd.services.NetworkManager-dispatcher = {
>        wantedBy = [ "network.target" ];
> -      restartTriggers = [ configFile ];
> +      restartTriggers = [ configFile overrideNameserversScript ];

too bad we can't just watch on the directory, but this contains the nameserver list, so it should work.
