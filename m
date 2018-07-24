From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ecr-credential-helper: init at 0.1.0
Date: Tue, 24 Jul 2018 15:45:37 +0000
Message-ID: <44050.rc204809529@nixpkgs.nixlore.dev>
In-Reply-To: <44050.rc204771847@nixpkgs.nixlore.dev>
References: <44050@nixpkgs.nixlore.dev> <44050.rc204771847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44050#discussion_r204809529
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/amazon-ecr-credential-helper/default.nix b/pkgs/tools/admin/amazon-ecr-credential-helper/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +buildGoPackage rec {
> +  name = "amazon-ecr-credential-helper-${version}";
> +  version = "0.1.0";
> +
> +  goPackagePath = "github.com/awslabs/amazon-ecr-credential-helper";
> +
> +  src = fetchurl {

oh, thank you for pointing that out! I was always thinking about the time it takes to fetch the src.
