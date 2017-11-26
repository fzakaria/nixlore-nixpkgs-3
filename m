From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OCRmyPDF: v.5.4.3
Date: Sun, 26 Nov 2017 07:58:48 +0000
Message-ID: <32053.rc153062635@nixpkgs.nixlore.dev>
In-Reply-To: <32053.patch.6243fad1c2f3@nixpkgs.nixlore.dev>
References: <32053@nixpkgs.nixlore.dev> <32053.patch.6243fad1c2f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32053#discussion_r153062635
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfrw/default.nix b/pkgs/development/python-modules/pdfrw/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1x1yp63lg3jxpg9igw8lh5rc51q353ifsa1bailb4qb51r54kh0d";
> +  };
> +
> +  static_pdfs = fetchFromGitHub {

this should be in a let expression outside `buildPythonPackage`
