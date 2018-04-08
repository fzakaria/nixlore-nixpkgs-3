From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openzwave & pythonPackages.python_openzwave: init at 20180404 and 0.4.4
Date: Sun, 08 Apr 2018 08:55:42 +0000
Message-ID: <38577.rc179940664@nixpkgs.nixlore.dev>
In-Reply-To: <38577.rc179937763@nixpkgs.nixlore.dev>
References: <38577@nixpkgs.nixlore.dev> <38577.rc179937763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38577#discussion_r179940664
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/openzwave/default.nix b/pkgs/misc/drivers/openzwave/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [ doxygen libxml2 git which pkgconfig graphviz-nox ];
> +  buildInputs = [ udev ];
> +
> +  preBuild = ''
> +    makeFlagsArray+=("DESTDIR=$out")
> +    makeFlagsArray+=("PREFIX=$out")
> +    makeFlagsArray+=("pkgconfigdir=lib/pkgconfig")
> +    makeFlagsArray+=("sysconfigdir=etc/openzwave")

Yeah, that's the fixupPhase. If it's not getting the prefix and destdir it just don't put any files in the store path.
