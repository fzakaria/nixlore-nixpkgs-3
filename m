From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openzwave & pythonPackages.python_openzwave: init at 20180404 and 0.4.4
Date: Sun, 08 Apr 2018 08:57:58 +0000
Message-ID: <38577.rc179940726@nixpkgs.nixlore.dev>
In-Reply-To: <38577.rc179937783@nixpkgs.nixlore.dev>
References: <38577@nixpkgs.nixlore.dev> <38577.rc179937783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38577#discussion_r179940726
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/openzwave/default.nix b/pkgs/misc/drivers/openzwave/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ doxygen libxml2 git which pkgconfig graphviz-nox ];
> +  buildInputs = [ udev ];
> +
> +  preBuild = ''
> +    makeFlagsArray+=("DESTDIR=$out")
> +    makeFlagsArray+=("PREFIX=$out")

Ok, I've gone through all the things now.

I've managed to set `PREFIX=` (as in empty string to not get the default `/usr/local/bin`).

And got rid of  most of fixup but had to patch the pkgconfig-file so the python library can be built.

I have tested it with the python library on x86_64 with home assistant as well. So at the moment it works and is slightly less ugly :)
