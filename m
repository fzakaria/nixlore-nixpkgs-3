From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bibata-cursors: 0.4.1
Date: Wed, 12 Dec 2018 14:50:56 +0000
Message-ID: <51871.rc241043833@nixpkgs.nixlore.dev>
In-Reply-To: <51871.rc240982843@nixpkgs.nixlore.dev>
References: <51871@nixpkgs.nixlore.dev> <51871.rc240982843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51871#discussion_r241043833
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/bibata-cursors/default.nix b/pkgs/data/icons/bibata-cursors/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KaizIqbal";
> +    repo = "Bibata_Cursor";
> +    rev = "v${version}";
> +    sha256 = "14gvpjp4gv0m59qr8wls7xs5yjx5llldyzack5kg5cg2mzk2nsml";
> +  };
> +
> +  shellHook = ''

So the problematic line [is this one](https://github.com/KaizIqbal/Bibata_Cursor/blob/master/build.sh#L366) in `build.sh`
Since it is not needed (as you point out) and you are not using the installer script, I think patching that line entirely in your `postPatch` hook would be more straightforward?
Something like `substituteInPlace build.sh --replace "gksu " ""`

And then you should be able to remove `gksu` from your derivation inputs entirely
