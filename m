From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 20:23:09 +0000
Message-ID: <21243.rc96123707@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.17efce473183@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.17efce473183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96123707
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -43,23 +51,37 @@ in
> [...]
> +      default = [];
> +      example = literalExample
> +        ''
> +          [ (self: super: {
> +              openssh = super.openssh.override {
> +                hpnSupport = true;
> +                withKerberos = true;
> +                kerberos = self.libkrb5

nit: missing semicolon
