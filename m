From: "jcranmer" <jcranmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Wed, 31 May 2017 17:14:50 +0000
Message-ID: <26275.rc119418015@nixpkgs.nixlore.dev>
In-Reply-To: <26275.patch.3d601f6a8a4b@nixpkgs.nixlore.dev>
References: <26275@nixpkgs.nixlore.dev> <26275.patch.3d601f6a8a4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275#discussion_r119418015
X-GitHub-Login: jcranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -67,17 +60,17 @@ stdenv.mkDerivation {
> [...]
> -    substituteInPlace src/rust-installer/gen-install-script.sh \
> -      --replace /bin/echo "$(type -P echo)"
> -    substituteInPlace src/rust-installer/gen-installer.sh \
> -      --replace /bin/echo "$(type -P echo)"
> +    # substituteInPlace src/rust-installer/gen-install-script.sh \
> +    #   --replace /bin/echo "$(type -P echo)"
> +    # substituteInPlace src/rust-installer/gen-installer.sh \
> +    #   --replace /bin/echo "$(type -P echo)"

These commented out lines in the patch command--maybe they should be deleted if not necessary?
