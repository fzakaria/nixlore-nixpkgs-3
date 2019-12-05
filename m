From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gertty: init at 1.6.0
Date: Thu, 05 Dec 2019 07:09:24 +0000
Message-ID: <74998.rc354138680@nixpkgs.nixlore.dev>
In-Reply-To: <74998.r327342880@nixpkgs.nixlore.dev>
References: <74998@nixpkgs.nixlore.dev> <74998.r327342880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74998#discussion_r354138680
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gertty/default.nix b/pkgs/development/tools/gertty/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = python3.pkgs.fetchPypi {
> +    inherit pname version;
> +    sha256 = "1pvpca59z5rcir7lz2yimwiqjvd8yhnwjskxna2bslyfwv996d8w";
> +  };
> +
> +  doCheck = true;
> +
> +  # XXX Missing maintainers?

According to the contributions guidelines newly submitted packages should have a maintainer: https://nixos.org/nixpkgs/manual/#reviewing-contributions-package-updates
Feel free to add yourself as maintainer in maintainers/maintainer-list.nix. This would mainly involve you receiving notifications on pull-requests about your package or (if these will be re-enabled) e-mail notifications on failing [hydra builds](https://hydra.nixos.org/job/nixpkgs).
