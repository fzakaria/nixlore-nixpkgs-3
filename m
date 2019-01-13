From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-universal-prefetch: init at 0.2.0
Date: Sun, 13 Jan 2019 13:13:56 +0000
Message-ID: <53436.rc247346288@nixpkgs.nixlore.dev>
In-Reply-To: <53436.patch.b371be5298d6@nixpkgs.nixlore.dev>
References: <53436@nixpkgs.nixlore.dev> <53436.patch.b371be5298d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53436#discussion_r247346288
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-universal-prefetch/default.nix b/pkgs/tools/package-management/nix-universal-prefetch/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv
> +, fetchFromGitHub
> +, ruby
> +}:
> +
> +# No gems used, so mkDerivation is fine.
> +stdenv.mkDerivation rec {
> +  name = "nix-universal-prefetch-${version}";

Support for `pname` and `version` [has been added to `stdenv.mkDerivation`](https://github.com/NixOS/nixpkgs/blob/c8c53fcb1154999dabac350bebe12611a0f75024/pkgs/stdenv/generic/make-derivation.nix#L84) (it is not backported), so considering you already do add `version`, you should probably split `name` in `pname` as well.
