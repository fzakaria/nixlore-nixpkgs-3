From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Wed, 23 Oct 2019 07:09:00 +0000
Message-ID: <71291.rc337879672@nixpkgs.nixlore.dev>
In-Reply-To: <71291.rc337845624@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev> <71291.rc337845624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#discussion_r337879672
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

@aszlig while a lot of packages transitively depend on `cacert` during build time, they normally don't bake the certificate store inside their binaries, but we point them to look into `/etc/ssl/certs/ca-(certificates,bundle).crt` at runtime. Custom CAs can be added there through the `security.pki.certificate[Files]` options, which should not rebuild the world, and I'd consider a software not honoring this location a bug.
