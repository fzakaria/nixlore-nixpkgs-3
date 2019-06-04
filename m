From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Amazon Images for Aarch64
Date: Tue, 04 Jun 2019 16:25:02 +0000
Message-ID: <62042.rc290384332@nixpkgs.nixlore.dev>
In-Reply-To: <62042.patch.9898fd0e8e47@nixpkgs.nixlore.dev>
References: <62042@nixpkgs.nixlore.dev> <62042.patch.9898fd0e8e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62042#discussion_r290384332
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -196,6 +196,22 @@ in rec {
>    );
>  
>  
> +  # A disk image that can be imported to Amazon EC2 and registered as an AMI
> +  amazon_image = forMatchingSystems [ "x86_64-linux" "aarch64-linux" ] (system:

`amazon_image` -> `amazonImage`.
