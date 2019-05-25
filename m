From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Sat, 25 May 2019 22:11:23 +0000
Message-ID: <56265.rc287576410@nixpkgs.nixlore.dev>
In-Reply-To: <56265.patch.191e4b075547@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.patch.191e4b075547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r287576410
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/heartbeat.nix b/nixos/modules/services/logging/heartbeat.nix
> @@ -54,16 +54,18 @@ in
> [...]
> +    ];
> +
>      systemd.services.heartbeat = with pkgs; {
>        description = "heartbeat log shipper";
>        wantedBy = [ "multi-user.target" ];
>        preStart = ''
>          mkdir -p "${cfg.stateDir}"/{data,logs}
> -        chown nobody:nogroup "${cfg.stateDir}"/{data,logs}

NOTE: I did not get around to fixing https://github.com/NixOS/nixpkgs/issues/55370 here, should be done in a follow-up PR though.
