From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Mon, 23 Mar 2020 17:30:00 +0000
Message-ID: <82410.rc396628268@nixpkgs.nixlore.dev>
In-Reply-To: <82410.patch.80748d278918@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev> <82410.patch.80748d278918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#discussion_r396628268
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-survival/default.nix b/pkgs/development/python-modules/scikit-survival/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    sha256 = "0q47ifqrjyviszxz68hcgk10wcajnp9cinvl45h5zw6a478y7j15";
> +  };
> +
> +  # Works with pandas >= 1.0.1
> +  # waiting for upstream to merge and release new version
> +  postPatch = ''
> +    substituteInPlace requirements/prod.txt \
> +      --replace "pandas >=0.21,<0.26" "pandas >=1.0.1"

don't tie it to specific pandas at all. Just require "pandas"
