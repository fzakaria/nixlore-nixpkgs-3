From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Sun, 16 Dec 2018 22:12:04 +0000
Message-ID: <51947.rc241998471@nixpkgs.nixlore.dev>
In-Reply-To: <51947.rc241575628@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.rc241575628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r241998471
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

You can also checkout the last section here: https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/
