From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animbar: init at 1.2
Date: Tue, 07 Aug 2018 20:31:22 +0000
Message-ID: <44608.rc208374933@nixpkgs.nixlore.dev>
In-Reply-To: <44608.rc208356549@nixpkgs.nixlore.dev>
References: <44608@nixpkgs.nixlore.dev> <44608.rc208356549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44608#discussion_r208374933
X-GitHub-Login: leenaars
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

Yes, I have tried. It fails to build without qt4.
Regarding removal of qt4: I've not involved with the discussion so far, but I'm in the camp of @vcunat of peaceful coexistence. I see no point in removing an entire toolkit from Nixpkgs 'just because you can'. Like in the case of this software: I'm not aware of a real equivalent. It does its (simple but unique) job. And it is uncertain whether it will ever be changed to some new version of Qt - what need would there be. 

qt4 stands for a decade of free software history. If you don't have any software that uses qt4 installed, it does not burden you. And if you want to use it, you are willing to pay the 'price' of extra storage. Of course, in case of software that can be built with both there is no need to have two versions - and moving those to "qt5 exclusive" is a sane thing to optimise the common experience.... but removal isn't necessary.
