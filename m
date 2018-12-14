From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: mandelbulber2
Date: Fri, 14 Dec 2018 12:28:53 +0000
Message-ID: <52038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52038
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Mandelbulber creatively generates three-dimensional fractals. Explore trigonometric, hyper-complex, Mandelbox, IFS, and many other 3D fractals."

https://github.com/buddhi1980/mandelbulber2

Packaging notes
--

I confirmed that their .tar.gz source releases work on Debian 9.6 with their Debian install instructions, so this package will probably require bringing in the equivalent of

```
sudo apt-get install build-essential libqt5gui5 qt5-default libpng16-16 \
    libpng-dev qttools5-dev qttools5-dev-tools libgomp1 libgsl-dev \
    libsndfile1-dev qtmultimedia5-dev libqt5multimedia5-plugins liblzo2-2 \
    liblzo2-dev
```

and patching some `/usr/share/` paths:

```
mandelbulber2/deploy/share/mandelbulber2/data/mandelbulber_1.21_defaults.fract
415:file_background /usr/share/mandelbulber/textures/background.jpg;
416:file_envmap /usr/share/mandelbulber/textures/envmap.jpg;
417:file_lightmap /usr/share/mandelbulber/textures/lightmap.jpg;

mandelbulber2/src/system.hpp
52:#define SHARED_DIR "/usr/share/mandelbulber2"
61:#define SHARED_DOC_DIR "/usr/share/doc/mandelbulber2"

mandelbulber2/deploy/share/mandelbulber2/examples/Krzysztof Marczak collection - license Creative Commons (CC-BY 4.0)/Construct by Ectoplaz 2.fract
30:file_lightmap /usr/share/mandelbulber2/textures/lightmap2.jpg;

mandelbulber2/deploy/share/mandelbulber2/examples/Sebastian Jennen collection - license Creative Commons  (CC-BY 4.0)/aexion blue-sky-two-suns.fract
33:file_background /usr/share/mandelbulber2/textures/envmap6.jpg;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52038
