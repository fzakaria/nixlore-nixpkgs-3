From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Ntp default restrictions
Date: Fri, 23 Nov 2018 10:13:17 +0000
Message-ID: <50762.rc235894289@nixpkgs.nixlore.dev>
In-Reply-To: <50762.rc235513719@nixpkgs.nixlore.dev>
References: <50762@nixpkgs.nixlore.dev> <50762.rc235513719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50762#discussion_r235894289
X-GitHub-Login: coretemp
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

For me it was clear the first time, but I wouldn't mind a rewording.
