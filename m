From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animbar: init at 1.2
Date: Tue, 07 Aug 2018 19:26:33 +0000
Message-ID: <44608.rc208356549@nixpkgs.nixlore.dev>
In-Reply-To: <44608.patch.94cfada461af@nixpkgs.nixlore.dev>
References: <44608@nixpkgs.nixlore.dev> <44608.patch.94cfada461af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44608#discussion_r208356549
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/animbar/default.nix b/pkgs/applications/graphics/animbar/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/${pname}/${name}.tar.bz2";
> +    sha256 = "0836nwcpyfdrapyj3hbg3wh149ihc26pc78h01adpc7c0r7d9pr9";
> +  };
> +
> +  nativeBuildInputs = [ cmake  ];
> +
> +  buildInputs = [ qt4 file ];

Have you tried to build this with qt5? We are trying to get rid of qt4 in nixpkgs, see #33248 .
