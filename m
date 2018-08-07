From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animbar: init at 1.2
Date: Tue, 07 Aug 2018 20:41:44 +0000
Message-ID: <44608.rc208378013@nixpkgs.nixlore.dev>
In-Reply-To: <44608.rc208356549@nixpkgs.nixlore.dev>
References: <44608@nixpkgs.nixlore.dev> <44608.rc208356549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44608#discussion_r208378013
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

> Yes, I have tried. It fails to build without qt4.

Fine, that's all I wanted to know. My opionion on the general issue is that, if a package supports both qt4 and qt5, we should prefer qt5. But there's no reason to refuse packages that need qt4.
