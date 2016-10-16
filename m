From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HylaFAX+: init at 5.5.8
Date: Sun, 16 Oct 2016 06:23:14 +0000
Message-ID: <19392.rc83546119@nixpkgs.nixlore.dev>
In-Reply-To: <19392.rc83539452@nixpkgs.nixlore.dev>
References: <19392@nixpkgs.nixlore.dev> <19392.rc83539452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19392#discussion_r83546119
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafaxp.nix b/nixos/modules/services/networking/hylafaxp.nix
> @@ -0,0 +1,262 @@
> [...]
> +        Be sure to copy the results to configuration.nix!
> +      '';
> +    };
> +
> +    services.hylafaxp.pagesizes = mkOption {
> +      type = types.lines;
> +      default = ''
> +        #	$Id: pagesizes.in 2 2005-11-11 21:32:03Z faxguy $

Yeah it's the paper size you send.
HylaFAX usually distributes with Letter as a default but I've taken the liberty to use ISO A4 instead since that's what I, and presumably, most of the NixOS user base, uses.

Anyhow, Americans\Japanese will want to change this.
