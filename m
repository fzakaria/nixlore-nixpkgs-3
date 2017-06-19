From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nas: init at 1.9.4
Date: Mon, 19 Jun 2017 15:02:21 +0000
Message-ID: <26712.rc122732837@nixpkgs.nixlore.dev>
In-Reply-To: <26712.patch.69aa5f5540d3@nixpkgs.nixlore.dev>
References: <26712@nixpkgs.nixlore.dev> <26712.patch.69aa5f5540d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26712#discussion_r122732837
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nas/default.nix b/pkgs/servers/nas/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/${pname}/${pname}-${version}.src.tar.gz";
> +    sha256 = "17dk0ckm6mp1ajc0cd6bwyi638ynw2f6bhbn7gynrs0wfmiyldng";
> +  };
> +
> +  buildInputs = [ imake bison flex gccmakedep ]

`imake`, `bison`, `flex`, `gccmakedep` should be in `nativeBuildInputs`.
