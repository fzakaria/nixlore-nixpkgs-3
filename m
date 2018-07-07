From: "qoelet" <qoelet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcrack: init 0.16
Date: Sat, 07 Jul 2018 16:04:08 +0000
Message-ID: <43144.rc200816059@nixpkgs.nixlore.dev>
In-Reply-To: <43144.rc200815967@nixpkgs.nixlore.dev>
References: <43144@nixpkgs.nixlore.dev> <43144.rc200815967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43144#discussion_r200816059
X-GitHub-Login: qoelet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pdfcrack/default.nix b/pkgs/tools/security/pdfcrack/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/pdfcrack/pdfcrack/pdfcrack-${version}.tar.gz";
> +    sha256 = "1vvkrg3niinz0j9wwm31laxgmd7wdz201kn82b3dbksc0w1v4rbq";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv pdfcrack $out/bin

That's definitely nicer, amended.
