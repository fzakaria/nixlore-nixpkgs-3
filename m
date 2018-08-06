From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Mon, 06 Aug 2018 19:04:16 +0000
Message-ID: <44556.rc207997067@nixpkgs.nixlore.dev>
In-Reply-To: <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r207997067
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,210 @@
> [...]
> +
> +    before = mkOption {
> +      default = "72h";
> +      type = types.str;
> +      description = "The interval before a certificate expires to start attempting to renew it.";
> +    };
> +
> +    interval = mkOption {

For these 2 options (`interval` and `before`), the `acme` module already has options that probably do the same: `security.acme.{renewInterval,validMin}`. So I suggest using the acme names for them.
