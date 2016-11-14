From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: init 2.2
Date: Mon, 14 Nov 2016 15:22:34 +0000
Message-ID: <20408.rc87821190@nixpkgs.nixlore.dev>
In-Reply-To: <20408.patch.04121437bea4@nixpkgs.nixlore.dev>
References: <20408@nixpkgs.nixlore.dev> <20408.patch.04121437bea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20408#discussion_r87821190
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "singularity";
> +    rev = "${version}";
> +    sha256 = "19g43gfdy5s8y4252474cp39d6ypn5dd37wp0s21fgd13vqy26px";
> +  };
> +
> +  buildInputs = [ autoconf automake libtool ];
> +
> +  preConfigure = ''

I think you can use the `autoreconfHook` instead
