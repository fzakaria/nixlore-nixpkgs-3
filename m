From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init automirror at v49
Date: Fri, 22 Feb 2019 08:43:11 +0000
Message-ID: <56153.rc259253244@nixpkgs.nixlore.dev>
In-Reply-To: <56153.rc259059425@nixpkgs.nixlore.dev>
References: <56153@nixpkgs.nixlore.dev> <56153.rc259059425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56153#discussion_r259253244
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/automirror/default.nix b/pkgs/tools/misc/automirror/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  patchPhase = "sed -i s#/usr##g Makefile";
> +
> +  buildInputs = [ git ronn ];
> +
> +  installPhase = ''
> +    make install DESTDIR=$out

updated - thanks for the hint :+1:
