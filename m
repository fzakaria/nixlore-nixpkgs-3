From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guardian-agent: init at 0.7.2-beta
Date: Sun, 07 Jul 2019 18:32:07 +0000
Message-ID: <63898.rc300879344@nixpkgs.nixlore.dev>
In-Reply-To: <63898.rc300844446@nixpkgs.nixlore.dev>
References: <63898@nixpkgs.nixlore.dev> <63898.rc300844446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63898#discussion_r300879344
X-GitHub-Login: mmahut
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

All of these are runtime dependecies, moved them to ```propagatedBuildInputs```, the ```wrapProgram``` doesn't work with a script, I'm not sure if there is an alternative?
