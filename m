From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeronet: init at 0.6.2
Date: Mon, 21 May 2018 18:48:37 +0000
Message-ID: <40883.rc189679933@nixpkgs.nixlore.dev>
In-Reply-To: <40883.patch.0ea1979f0bdd@nixpkgs.nixlore.dev>
References: <40883@nixpkgs.nixlore.dev> <40883.patch.0ea1979f0bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40883#discussion_r189679933
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/zeronet/default.nix b/pkgs/applications/networking/p2p/zeronet/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "0v19jjirkyv8hj2yfdj0c40zwynn51h2bj4issn5blr95vhfm8s7";
> +  };
> +
> +  propagatedBuildInputs = [ msgpack gevent ];
> +
> +  format = "other";
> + 
> +  buildPhase = "python -O -m compileall .";

`${python.interpreter}` instead of `python`
