From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add BAP to nixpkgs
Date: Mon, 03 Apr 2017 07:31:21 +0000
Message-ID: <24586.rc109353855@nixpkgs.nixlore.dev>
In-Reply-To: <24586.patch.e010c25ba41a@nixpkgs.nixlore.dev>
References: <24586@nixpkgs.nixlore.dev> <24586.patch.e010c25ba41a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24586#discussion_r109353855
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbap/default.nix b/pkgs/development/libraries/libbap/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "bap-bindings";
> +    rev = "b3da5bd5cdb3d646015ccdeb886b5ea8fd85a108";
> +    sha256 = "0cwfyfpxbi9bm4kkpamyd7mgsm5b6j1rh217fqb5gi05wg45rkbb";
> +  };
> +
> +  preConfigure = "autoconf";
> +
> +  buildInputs = [ autoconf which ocaml bap findlib ctypes ];

`autoconf` and `which` belong to `nativeBuildInputs`
