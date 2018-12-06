From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform-docs: init at 0.5.0
Date: Thu, 06 Dec 2018 01:50:58 +0000
Message-ID: <51579.rc239304327@nixpkgs.nixlore.dev>
In-Reply-To: <51579.patch.4774eb1b2af6@nixpkgs.nixlore.dev>
References: <51579@nixpkgs.nixlore.dev> <51579.patch.4774eb1b2af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51579#discussion_r239304327
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-docs/default.nix b/pkgs/applications/networking/cluster/terraform-docs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  preBuild = ''
> +    buildFlagsArray+=("-ldflags" "-X main.version=${version}")
> +  '';
> +
> +  meta = with lib; {
> +    description = "A utility to generate documentation from Terraform modules in various output formats.";
> +    homepage = "https://${goPackagePath}/";

I like to leave this human readable because people tend to jump to these links during review.
