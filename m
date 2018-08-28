From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall service: respect marks in rpfilter
Date: Tue, 28 Aug 2018 21:41:58 +0000
Message-ID: <39054.rc213482211@nixpkgs.nixlore.dev>
In-Reply-To: <39054.rc182267702@nixpkgs.nixlore.dev>
References: <39054@nixpkgs.nixlore.dev> <39054.rc182267702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39054#discussion_r213482211
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -123,7 +123,7 @@ let
>        # Perform a reverse-path test to refuse spoofers
>        # For now, we just drop, as the raw table doesn't have a log-refuse yet

IMO this is fine. Using `validmark` shouldn't cause any (additional) trouble.

I don't think it is an issue using the rpfilter mod in conjunction with the sysctl. It is the only option for IPv6 anyway.
