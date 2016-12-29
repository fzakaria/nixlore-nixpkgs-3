From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.voltron: init at 0.1.7
Date: Thu, 29 Dec 2016 08:37:00 +0000
Message-ID: <21398.rc94112084@nixpkgs.nixlore.dev>
In-Reply-To: <21398.patch.f4a027b7b23b@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev> <21398.patch.f4a027b7b23b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398#discussion_r94112084
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blessed/default.nix b/pkgs/development/python-modules/blessed/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "blessed";
> +  name = "${pname}-${version}";
> +  version = "1.14.1";
> +  src = pkgs.fetchurl {
> +    url = "mirror://pypi/b/${pname}/${name}.tar.gz";
> +    sha256 = "0wy0na399swybp5bzys31pn57vg34bjsl0kv5zf496996gc8k8jq";
> +  };
> +  doCheck = false;

Don't just disable tests. Always include a comment explaining why they're disabled.
