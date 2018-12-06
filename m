From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform-docs: init at 0.5.0
Date: Thu, 06 Dec 2018 11:10:00 +0000
Message-ID: <51579.rc239413192@nixpkgs.nixlore.dev>
In-Reply-To: <51579.rc239304327@nixpkgs.nixlore.dev>
References: <51579@nixpkgs.nixlore.dev> <51579.rc239304327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51579#discussion_r239413192
X-GitHub-Login: zimbatm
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

good point, fixed
