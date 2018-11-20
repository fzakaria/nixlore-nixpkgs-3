From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Tue, 20 Nov 2018 15:25:26 +0000
Message-ID: <50316.rc235047294@nixpkgs.nixlore.dev>
In-Reply-To: <50316.rc233543009@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev> <50316.rc233543009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#discussion_r235047294
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.conf b/nixos/modules/services/system/nscd.conf
> @@ -4,24 +4,24 @@ paranoia                no
> [...]
>  check-files             group           yes
>  persistent              group           no
>  shared                  group           yes
>  
>  enable-cache            hosts           yes
>  positive-time-to-live   hosts           600
> -negative-time-to-live   hosts           5
> +negative-time-to-live   hosts           0

Yes, I’ve had this problem for more than a month now, so the release must have it as well.
