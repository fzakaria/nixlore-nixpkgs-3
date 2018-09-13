From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaview: init at 4.7
Date: Thu, 13 Sep 2018 09:46:27 +0000
Message-ID: <46595.rc217323719@nixpkgs.nixlore.dev>
In-Reply-To: <46595.patch.544ceb5b65b3@nixpkgs.nixlore.dev>
References: <46595@nixpkgs.nixlore.dev> <46595.patch.544ceb5b65b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46595#discussion_r217323719
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/seaview/default.nix b/pkgs/applications/science/biology/seaview/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchurl {
> +    url = "ftp://pbil.univ-lyon1.fr/pub/mol_phylogeny/seaview/archive/seaview_${version}.tar.gz";
> +    sha256 = "0fhyq7dcn0izhwcfin9ajsr7kmmsqm9f1np1rmhzg4digfwqb29n";
> +  };
> +
> +  buildInputs = with pkgs; [ fltk libjpeg ];
> +
> +  patchPhase = "sed -i 's#PATH=/bin:/usr/bin#/usr/bin/env#' seaview.cxx";

Am I reading the source correctly that this is only used to get `rm`? And in that case, can you patch in the actual path from coreutils instead?
