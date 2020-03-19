From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pdftools.pdfposter init at 0.7.post1
Date: Thu, 19 Mar 2020 17:55:23 +0000
Message-ID: <82926.rc395215661@nixpkgs.nixlore.dev>
In-Reply-To: <82926.patch.58536f080ccd@nixpkgs.nixlore.dev>
References: <82926@nixpkgs.nixlore.dev> <82926.patch.58536f080ccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82926#discussion_r395215661
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfposter/default.nix b/pkgs/development/python-modules/pdfposter/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0c1avpbr9q53yzq5ar2x485rmp9d0l3z27aham32bg7gplzd7w0j";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "pdfposter is much like poster does for Postscript files, but working with PDF.";

`meta.description` should:

*    Be capitalized.
*    Not start with the package name.
*    Not have a period at the end.
(see https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)
