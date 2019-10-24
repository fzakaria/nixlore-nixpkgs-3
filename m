From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Thu, 24 Oct 2019 06:02:01 +0000
Message-ID: <71291.rc338393684@nixpkgs.nixlore.dev>
In-Reply-To: <71291.rc337845624@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev> <71291.rc337845624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#discussion_r338393684
X-GitHub-Login: flokli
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

@aszlig The tests now pass, we download the certificates from pebble and manually specify them while running curl. While this requires some custom setup in the `testScript`, I think it's still wayy less complicated compared to setting up boulder (or patching pebble to use a pre-generated CA - it's only kept in memory currently)

I'm a bit worried about boulder being a bit too complicated just for a NixOS test - if it would be a proper NixOS module, with someone actually using it in a production setting, that would be another thing, but at least for now, I'd prefer sticking with manually fetching and setting `--cacert` instead of having a large amount of test harness code.

Are you fine with that?
