From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Ntp default restrictions
Date: Wed, 21 Nov 2018 19:32:40 +0000
Message-ID: <50762.rc235515851@nixpkgs.nixlore.dev>
In-Reply-To: <50762.rc235513719@nixpkgs.nixlore.dev>
References: <50762@nixpkgs.nixlore.dev> <50762.rc235513719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50762#discussion_r235515851
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
> @@ -40,16 +40,21 @@ in
> [...]
>          type = types.listOf types.str;
>          description = ''
>            The restriction flags to be set by default.
> -          As recommended by 6.5.1.1.3 "No" of http://support.ntp.org/bin/view/Support/AccessRestrictions
> +
> +          The default flags prevent external hosts from using ntpd as a DDoS
> +          reflector, seting system time, and querying OS/ntpd version.
> +          As recommended by 6.5.1.1.3 "No" of

Oh I see, was quite confused, I thought it meant "6.5.1.1.3 No = Number 6.5.1.1.3". I'd appreciate a rewording. Maybe "As recommended by <link> if you don't want others to see your server status information"
