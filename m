From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcrack: init 0.16
Date: Sat, 07 Jul 2018 15:59:56 +0000
Message-ID: <43144.rc200815971@nixpkgs.nixlore.dev>
In-Reply-To: <43144.patch.327c2dc65dd7@nixpkgs.nixlore.dev>
References: <43144@nixpkgs.nixlore.dev> <43144.patch.327c2dc65dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43144#discussion_r200815971
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pdfcrack/default.nix b/pkgs/tools/security/pdfcrack/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    mv pdfcrack $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    homepage = http://pdfcrack.sourceforge.net/;
> +    description = "Small command line driven tool for recovering passwords and content from PDF files";
> +    license = with licenses; [ gpl2 ];
> +    platforms = stdenv.lib.platforms.linux;

no `stdenv.lib`
