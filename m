From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hashcash: init at 1.22
Date: Mon, 07 Jan 2019 23:43:40 +0000
Message-ID: <52075.rc245836252@nixpkgs.nixlore.dev>
In-Reply-To: <52075.patch.6b8c09bffca8@nixpkgs.nixlore.dev>
References: <52075@nixpkgs.nixlore.dev> <52075.patch.6b8c09bffca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52075#discussion_r245836252
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashcash/default.nix b/pkgs/tools/security/hashcash/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "hashcash-${version}";
> +  version = "1.22";
> +
> +  buildInputs = [ openssl ];
> +
> +  src = fetchurl {
> +      url = "http://www.hashcash.org/source/hashcash-1.22.tgz";

Please use two spaces for indentation. Also use `${version}` in the URL, so it can be updated more easily.
