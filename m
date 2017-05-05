From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mb2md: init at 3.20
Date: Fri, 05 May 2017 15:12:35 +0000
Message-ID: <25457.rc115020324@nixpkgs.nixlore.dev>
In-Reply-To: <25457.patch.8d03054f77a3@nixpkgs.nixlore.dev>
References: <25457@nixpkgs.nixlore.dev> <25457.patch.8d03054f77a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25457#discussion_r115020324
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mb2md/default.nix b/pkgs/tools/text/mb2md/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  name = "mb2md-${version}";
> +
> +  src = fetchurl {
> +    url = "http://batleth.sapienti-sat.org/projects/mb2md/mb2md-${version}.pl.gz";
> +    sha256 = "0bvkky3c90738h3skd2f1b2yy5xzhl25cbh9w2dy97rs86ssjidg";
> +  };
> +
> +  buildInputs = [ makeWrapper perl ];

`makeWrapper` is a `nativeBuildInput`.
