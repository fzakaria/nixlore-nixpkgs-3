From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Wed, 23 Oct 2019 09:58:40 +0000
Message-ID: <71291.rc337956097@nixpkgs.nixlore.dev>
In-Reply-To: <71291.rc337845624@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev> <71291.rc337845624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#discussion_r337956097
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/letsencrypt/common.nix b/nixos/tests/common/letsencrypt/common.nix
> @@ -1,12 +1,17 @@
> [...]
>      nodes.letsencrypt.config.networking.primaryIPAddress
>    ];
>  
> +  security.pki.certificateFiles = [ letsencrypt-ca ];
> +
>    nixpkgs.overlays = lib.singleton (self: super: {
> -    cacert = super.cacert.overrideDerivation (drv: {
> +    cacert-le = super.cacert.overrideDerivation (drv: {

I can update the PR to use that later today!

Thanks for the help @fpletz btw, it's very much appreciated :)
