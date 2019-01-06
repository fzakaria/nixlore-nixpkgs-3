From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clair: init at 2.0.7
Date: Sun, 06 Jan 2019 19:37:59 +0000
Message-ID: <53476.rc245519566@nixpkgs.nixlore.dev>
In-Reply-To: <53476.patch.23da4c67c8de@nixpkgs.nixlore.dev>
References: <53476@nixpkgs.nixlore.dev> <53476.patch.23da4c67c8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53476#discussion_r245519566
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/clair/default.nix b/pkgs/tools/admin/clair/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "coreos";
> +    repo = "clair";
> +    rev = "v${version}";
> +    sha256 = "0n4pxdw71hd1rxzgf422fvycpjkrxxnvcidys0hpjy7gs88zjz5x";
> +  };
> +
> +  buildInputs = [ makeWrapper ];

The `makeWrapper` dependecy should be in `nativeBuildInputs`. The purpose is explained in the [NixOS manual](https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies).
