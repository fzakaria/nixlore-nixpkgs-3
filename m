From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Thu, 02 May 2019 17:49:20 +0000
Message-ID: <59111.rc280528935@nixpkgs.nixlore.dev>
In-Reply-To: <59111.patch.fda89b28b528@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev> <59111.patch.fda89b28b528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#discussion_r280528935
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +let
> +  # latest version that runs without errors
> +  # https://github.com/ssbc/patchwork/issues/972
> +  version = "3.11.4";
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "patchwork-${version}";

I think the new best practice is to just use `pname = "patchwork"`
