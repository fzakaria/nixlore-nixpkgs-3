From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OCRmyPDF: v.5.4.3
Date: Sun, 26 Nov 2017 07:59:07 +0000
Message-ID: <32053.rc153062640@nixpkgs.nixlore.dev>
In-Reply-To: <32053.patch.6243fad1c2f3@nixpkgs.nixlore.dev>
References: <32053@nixpkgs.nixlore.dev> <32053.patch.6243fad1c2f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32053#discussion_r153062640
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfrw/default.nix b/pkgs/development/python-modules/pdfrw/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +      --replace "import expected" "from . import expected"
> +  '';
> +
> +  checkInputs = [ unittest2 ];
> +  
> +  checkPhase = ''
> +    # Copy over the test pdfs and stuff to the building directory
> +    cp -r $static_pdfs/* "./tests/static_pdfs"

`${static_pdfs}`
