From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mandelbulber2
Date: Fri, 19 Jul 2019 15:05:08 +0000
Message-ID: <52038.c513264462@nixpkgs.nixlore.dev>
In-Reply-To: <52038@nixpkgs.nixlore.dev>
References: <52038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52038#issuecomment-513264462
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have had success with
```nix
{ opencl ? false }:

with import <nixpkgs> {};

stdenv.mkDerivation rec {
  name = "mandelbulber-${version}";
  version = "2.18-1";

  src = fetchFromGitHub {
    owner = "buddhi1980";
    repo = "mandelbulber2";
    rev = "refs/tags/${version}";
    sha256 = "1h2vzzjwcnk21l19ygjnq5rhldzpf5xvg2r3l3a9j55ln1h0l0xg";
  };

  nativeBuildInputs = with qt5; [ makeWrapper qmake qttools ];
  buildInputs = with qt5; [ qtbase qtmultimedia ] ++
    [ libpng gsl libsndfile lzo ] ++
    lib.optionals opencl [ opencl-clhpp ocl-icd ];

  sourceRoot = "source/mandelbulber2";

  qmakeFlags = [ "qmake/mandelbulber${lib.optionalString opencl "-opencl"}.pro" ];

  preBuild = ''
      substituteInPlace "src/system.cpp" --replace "/usr" "$out"
  '';

  postFixup = ''
    wrapProgram $out/bin/mandelbulber2 \
      --prefix QT_PLUGIN_PATH : "${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}";

    for f in \
        "$out/share/mandelbulber2/examples/Sebastian Jennen collection - license Creative Commons  (CC-BY 4.0)/aexion blue-sky-two-suns.fract" \
        "$out/share/mandelbulber2/examples/Krzysztof Marczak collection - license Creative Commons (CC-BY 4.0)/Construct by Ectoplaz 2.fract" \
        "$out/share/mandelbulber2/data/mandelbulber_1.21_defaults.fract" \
        "$out/share/doc/mandelbulber2/NEWS"; do
      substituteInPlace "$f" --replace "/usr" "$out"
    done
  '';

  meta = {
    description = "A 3D fractal rendering engine";
    longDescription = "Mandelbulber creatively generates three-dimensional fractals. Explore trigonometric, hyper-complex, Mandelbox, IFS, and many other 3D fractals.";
    homepage = "https://mandelbulber.com";
    license = stdenv.lib.licenses.gpl3;
    maintainers = with stdenv.lib.maintainers; [ kovirobi ];
  };
}
```
For now you can just put it in a file, say "mandelbulber.nix", and do "nix-env -f mandelbulber.nix -i". You can pass "--arg opencl true" to nix-env if you want. I will try to get it into a package soon, but this means you don't have to wait for it to be upstreamed, you can build it yourself.
