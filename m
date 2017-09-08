From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Moe: init at 1.9
Date: Fri, 08 Sep 2017 14:44:16 +0000
Message-ID: <29114.rc137808536@nixpkgs.nixlore.dev>
In-Reply-To: <29114.patch.6126e3add47e@nixpkgs.nixlore.dev>
References: <29114@nixpkgs.nixlore.dev> <29114.patch.6126e3add47e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29114#discussion_r137808536
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/moe/default.nix b/pkgs/applications/editors/moe/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "1.9";
> +
> +  src = fetchurl{
> +    url = "http://ftp.gnu.org/moe/${name}.tar.lz";
> +    sha256 = "1wsfzy0iia0c89wnx1ilzw54wqcmlp2nz8mkpvc393z0zagrx48q";
> +  };
> +
> +  buildInputs = [ lzip ncurses ];

`lzip` should be `nativeBuildInput` if it is only used to unpack the tarball
