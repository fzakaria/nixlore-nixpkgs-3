From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netselect: 0.3 -> 0.4
Date: Mon, 12 Nov 2018 21:35:03 +0000
Message-ID: <50283.rc232819767@nixpkgs.nixlore.dev>
In-Reply-To: <50283.patch.a8ac1ef6a4b0@nixpkgs.nixlore.dev>
References: <50283@nixpkgs.nixlore.dev> <50283.patch.a8ac1ef6a4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50283#discussion_r232819767
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netselect/default.nix b/pkgs/tools/networking/netselect/default.nix
> @@ -1,19 +1,28 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace netselect-apt \
> +      --replace "/usr/bin/" ""
> +  '';
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  installPhase = ''

Why is a custom `installPhase` necessary now when it wasn't before?
