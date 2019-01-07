From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omping: init at 0.0.5
Date: Mon, 07 Jan 2019 08:27:51 +0000
Message-ID: <53498.rc245577126@nixpkgs.nixlore.dev>
In-Reply-To: <53498.patch.4e053fe4dfb8@nixpkgs.nixlore.dev>
References: <53498@nixpkgs.nixlore.dev> <53498.patch.4e053fe4dfb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53498#discussion_r245577126
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/omping/default.nix b/pkgs/applications/networking/omping/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo   = "omping";
> +    rev    = version;
> +    sha256 = "1f0vsbnhxp7bbgdnfqshryx3nhz2sqdnxdj068s0nmzsh53ckbf7";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace /usr/local $out \

You can use `makeFlags = [ "PREFIX=${placeholder "out"}" ];`
