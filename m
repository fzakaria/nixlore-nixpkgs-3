From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Thu, 13 Dec 2018 21:54:37 +0000
Message-ID: <51947.rc241575628@nixpkgs.nixlore.dev>
In-Reply-To: <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r241575628
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -0,0 +1,85 @@
> [...]
> +      createHome = true;
> +    };
> +
> +    systemd.services.thelounge = {
> +      description = "The Lounge web IRC client";
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];

I don't think this service needs `network-online.target`, does it?
Would it not just try to reconnect after some time?
