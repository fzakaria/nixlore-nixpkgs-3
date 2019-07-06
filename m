From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guardian-agent: init at 0.7.2-beta
Date: Sat, 06 Jul 2019 23:04:25 +0000
Message-ID: <63898.rc300844466@nixpkgs.nixlore.dev>
In-Reply-To: <63898.rc300844446@nixpkgs.nixlore.dev>
References: <63898@nixpkgs.nixlore.dev> <63898.rc300844446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63898#discussion_r300844466
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/guardian-agent/default.nix b/pkgs/tools/networking/guardian-agent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "05269y944hcabn6dqa66387rdhx81vcqcyjv6m1hdbz5ba8j7mqn";
> +  };
> +
> +  goPackagePath = "github.com/StanfordSNR/guardian-agent";
> +
> +  goDeps = ./deps.nix;
> +
> +  nativeBuildInputs = [ openssh autossh x11_ssh_askpass ];

As for `openssh` and `x11_ssh_askpass`, does the go code in `guardian-agent` need their executables at runtime?
