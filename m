From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-upfetch: init at 0.1.0
Date: Sun, 24 Feb 2019 19:51:16 +0000
Message-ID: <56311.rc259637233@nixpkgs.nixlore.dev>
In-Reply-To: <56311.patch.b70731200590@nixpkgs.nixlore.dev>
References: <56311@nixpkgs.nixlore.dev> <56311.patch.b70731200590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56311#discussion_r259637233
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-upfetch/default.nix b/pkgs/tools/package-management/nix-upfetch/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    asciidoc docbook_xml_dtd_45 docbook_xsl libxml2 libxslt
> +  ];
> +
> +  configurePhase = ''
> +    . configure.sh

Does [`configureScript`] (https://github.com/NixOS/nixpkgs/blob/bccab1610935329962b80259b60d3b2d347b69d4/pkgs/stdenv/generic/setup.sh#L1002) not work?
