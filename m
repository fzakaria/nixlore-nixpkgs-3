From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme-client: init at 0.1.6
Date: Thu, 18 Jan 2018 07:16:54 +0000
Message-ID: <33996.rc162264201@nixpkgs.nixlore.dev>
In-Reply-To: <33996.patch.179452154b4d@nixpkgs.nixlore.dev>
References: <33996@nixpkgs.nixlore.dev> <33996.patch.179452154b4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33996#discussion_r162264201
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/acme-client/default.nix b/pkgs/tools/networking/acme-client/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "acme-client-${version}";
> +  version = "0.1.16";
> +
> +  src = fetchurl {
> +    url = "https://kristaps.bsd.lv/acme-client/snapshots/acme-client-portable-${version}.tgz";
> +    sha512 = "730c20bdf9d72b24e66c54b009a282e04da3ea8ce3b9eb053750672c53c9586b2879d87a565ddbab033d7ba6a577dd6399313b20cf654b185905db4de988b6b7";

Nix format (Base32) is preferred. Also, `sha256` should be sufficient.
