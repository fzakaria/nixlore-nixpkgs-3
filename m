From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] excelCompare: init at 0.6.1
Date: Fri, 08 Feb 2019 23:48:16 +0000
Message-ID: <55434.rc255269674@nixpkgs.nixlore.dev>
In-Reply-To: <55434.patch.b66a76de9ecb@nixpkgs.nixlore.dev>
References: <55434@nixpkgs.nixlore.dev> <55434.patch.b66a76de9ecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55434#discussion_r255269674
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/excelCompare/default.nix b/pkgs/tools/text/excelCompare/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "ExcelCompare-${version}";
> +  version = "0.6.1";
> +  src = fetchurl {
> +    url = "https://github.com/na-ka-na/ExcelCompare/releases/download/${version}/ExcelCompare-${version}.zip";
> +    sha256 = "1304qraazqm8mgjgnijzl070l0haa8jds7spnsy3xwh3vda0ka4x";
> +  };
> +  buildInputs = [ jdk unzip makeWrapper ];

makewrapper and unzip should be nativeBuildInputs
