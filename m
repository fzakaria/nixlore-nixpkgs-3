From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Sun, 04 Nov 2018 09:40:25 +0000
Message-ID: <49684.rc230580076@nixpkgs.nixlore.dev>
In-Reply-To: <49684.patch.794158fcd54b@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev> <49684.patch.794158fcd54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#discussion_r230580076
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/angstrom/default.nix b/pkgs/development/ocaml-modules/angstrom/default.nix
> @@ -1,37 +1,25 @@
> [...]
> -    repo   = "angstrom";
> -    rev    = "${version}";
> -    sha256 = "0lh6024yf9ds0nh9i93r9m6p5psi8nvrqxl5x7jwl13zb0r9xfpw";
> +  minimumOCamlVersion = "4.03";
> +
> +  src = {
> +    github-owner = "inhabitedtype";
> +    sha256 = "0l6gr7hqjmfbhc0y34h6v9sm1qq9zbba9w5ccmk9qbca7r488cyp";

The hash should not change. But as Jörg mentioned above, the `src` attribute should be kept as is.
