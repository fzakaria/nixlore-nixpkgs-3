From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Tue, 28 Mar 2017 17:15:28 +0000
Message-ID: <22098.rc108480904@nixpkgs.nixlore.dev>
In-Reply-To: <22098.patch.ecae31a50cf1@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev> <22098.patch.ecae31a50cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#discussion_r108480904
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libblocksruntime/default.nix b/pkgs/development/libraries/libblocksruntime/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "b5c5274daf1e0e46ecc9ad8f6f69889bce0a0a5d";
> +    sha256 = "0ic4lagagkylcvwgf10mg0s1i57h4i25ds2fzvms22xj4zwzk1sd";
> +  };
> +
> +  buildInputs = [ clang ];
> +
> +  configurePhase = ''
> +    export CC=clang

I'd actually use the `clangStdenv` here, since that'll get you proper llvm-flavored libraries like libc++ and so on, and will be more standard I think.
