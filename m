From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Amazon Images for Aarch64
Date: Sat, 25 May 2019 10:08:38 +0000
Message-ID: <62042.rc287558047@nixpkgs.nixlore.dev>
In-Reply-To: <62042.patch.5501274b5f2f@nixpkgs.nixlore.dev>
References: <62042@nixpkgs.nixlore.dev> <62042.patch.5501274b5f2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62042#discussion_r287558047
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
> @@ -25,6 +25,9 @@ in
>        { assertion = cfg.hvm;
>          message = "Paravirtualized EC2 instances are no longer supported.";
>        }
> +      { assertion = cfg.efi -> cfg.hvm;

I don't know if this is a strict requirement, but it reduces the possible configurations to support.
