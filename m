From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request, ueberzug support in ranger
Date: Mon, 22 Apr 2019 00:51:48 +0000
Message-ID: <59906.c485295289@nixpkgs.nixlore.dev>
In-Reply-To: <59906@nixpkgs.nixlore.dev>
References: <59906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59906#issuecomment-485295289
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well i'm not the author of that derivation, someone made it for me
```
{ python3Packages, fetchFromGitHub, libX11, libXext }:

with python3Packages;

let
pillow-simd = pillow.overrideAttrs (_: rec {
	pname = "Pillow-SIMD";
	version = "5.4.1";

	src = fetchFromGitHub {
	owner = "uploadcare";
	repo = "pillow-simd";
	rev = version;
	sha256 = "07c4pkyfg641mb0xfqw349p5s11n4f241v3mkvba2z58w112kgmf";
	};
	});
in
buildPythonPackage rec {
    pname = "ueberzug";
    version = "18.1.3";

    src = fetchPypi {
	inherit pname version;
	sha256 = "1galc64vbi8d1nbq7d8387my87jq4kqmv30jhlcwrl8g7yph00kg";
    };

    postPatch = ''
	substituteInPlace setup.py --replace "pillow-simd" "pillow"
	'';

    buildInputs = [ libX11 libXext ];

    propagatedBuildInputs = [
	xlib
	    pillow-simd
	    psutil
	    docopt
	    attrs
    ];
}
```
