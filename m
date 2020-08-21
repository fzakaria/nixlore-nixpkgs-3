From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Fri, 21 Aug 2020 18:30:51 +0000
Message-ID: <49413.rc474860443@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473921360@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473921360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r474860443
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
> @@ -0,0 +1,297 @@
> [...]
> +        a total of two ports: the one specified by this option for the web
> +        interface, and the one above for websockets.
> +      '';
> +    };
> +
> +    allowedIPs = mkOption {
> +      type = with types; nullOr (listOf str);
> +      default = null;

`null` would mean allow all. But I've just noticed that this option was removed in a recent release so I'll just remove it as well.
