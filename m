From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: add test and additional config options [WIP]
Date: Tue, 17 Sep 2019 01:06:03 +0000
Message-ID: <68884.rc324944935@nixpkgs.nixlore.dev>
In-Reply-To: <68884.rc324607586@nixpkgs.nixlore.dev>
References: <68884@nixpkgs.nixlore.dev> <68884.rc324607586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68884#discussion_r324944935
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

That makes sense. Thanks for the explanation.

I look forward to reading such an RFC.
