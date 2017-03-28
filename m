From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Tue, 28 Mar 2017 17:13:17 +0000
Message-ID: <22098.rc108480408@nixpkgs.nixlore.dev>
In-Reply-To: <22098.patch.ecae31a50cf1@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev> <22098.patch.ecae31a50cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#discussion_r108480408
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +  buildPhase = ''${builder}'';
> +
> +  dontStrip = true;
> +
> +  installPhase = ''
> +    mkdir -p $out
> +
> +    # Extract the generated tarball into the store

Does the build process _have_ to generate a tarball? Feels kind of convoluted, but I guess such is life sometimes 😄
