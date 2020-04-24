From: "olynch" <olynch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_13 doesn't build
Date: Fri, 24 Apr 2020 14:07:37 +0000
Message-ID: <82008.c619032359@nixpkgs.nixlore.dev>
In-Reply-To: <82008@nixpkgs.nixlore.dev>
References: <82008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82008#issuecomment-619032359
X-GitHub-Login: olynch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who are frustrated by this, dropping in
```
      (stdenv.mkDerivation {
            name = "julia";
            src = pkgs.fetchurl {
                  url = "https://julialang-s3.julialang.org/bin/linux/x64/1.4/julia-1.4.1-linux-x86_64.tar.gz";
                  sha256 = "02k1a17lw7jdzc1ngbr6z6lqs3ivg8h95yxf7i61fy6nmsnqqvgx";
            };
            installPhase = ''
              mkdir $out
              cp -R * $out/
            '';
            dontStrip = true;
      })
```
into the packages list of a fully-loaded FHS works. I run julia in a FHS anyways, because libraries need it, so it's not a big drawback.
