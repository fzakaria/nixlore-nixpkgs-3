From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: add test and additional config options [WIP]
Date: Mon, 16 Sep 2019 10:42:47 +0000
Message-ID: <68884.rc324607586@nixpkgs.nixlore.dev>
In-Reply-To: <68884.patch.71080dfeb4a4@nixpkgs.nixlore.dev>
References: <68884@nixpkgs.nixlore.dev> <68884.patch.71080dfeb4a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68884#discussion_r324607586
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -140,50 +198,70 @@ in
> [...]
> -      "d '${stateDir}/data' 0700 unifi - - -"
> -    ];
> +    systemd.services.unifi-setup = {
> +      description = "UniFi controller daemon - setup";
> +      wantedBy = [ "multi-user.target" ];
> +      before = [ "unifi.service" ];
> +
> +      script = let

Is there still a reason to run this as its own service instead of as the `preStart` of the main service? If you could run this in the `preStart` I think you could drop the use of `tmpfiles` for `StateDirectory`.
