From: "dramaturg" <dramaturg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exoscale-cli: init at 1.12.0
Date: Tue, 05 May 2020 12:46:06 +0000
Message-ID: <86927.rc420080316@nixpkgs.nixlore.dev>
In-Reply-To: <86927.rc420059627@nixpkgs.nixlore.dev>
References: <86927@nixpkgs.nixlore.dev> <86927.rc420059627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86927#discussion_r420080316
X-GitHub-Login: dramaturg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/exoscale-cli/default.nix b/pkgs/tools/admin/exoscale-cli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    url = "https://github.com/exoscale/cli.git";
> +    rev = "${rev}";
> +    sha256 = "04ym7mfv565icj3lmd2nrvq9asawwmmzg09681pj9py61ws56bxr";
> +    fetchSubmodules = true;
> +  };
> +
> +  goPackagePath = "github.com/exoscale/cli";
> +  subPackages = [ "." ];

Doesn't look like it - if I remove this it dumps other binaries (doc) in the resulting `bin/`
