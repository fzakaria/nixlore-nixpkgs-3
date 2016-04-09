From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lombok: init at 1.16.8
Date: Sat, 09 Apr 2016 08:19:39 +0000
Message-ID: <14518.c207743549@nixpkgs.nixlore.dev>
In-Reply-To: <14518@nixpkgs.nixlore.dev>
References: <14518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14518#issuecomment-207743549
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I tried was a simple Ant build:

``` nix
{stdenv, fetchFromGitHub, jdk, ant}:

stdenv.mkDerivation  rec {
  name = "lombok-1.16.8";
  src = fetchFromGitHub {
    owner = "rzwitserloot";
    repo = "lombok";
    rev = "26ad9e7f5f4de77436d3d63e4a43e8cb77621c15";
    sha256 = "1jjjr5lf7fjaywf9grkb009al2prbg2dkcdj4bhjpnpx3b8gnc8k";
  };
  buildInputs = [ jdk ant ];
  buildPhase = "ant";
  installPhase = "mkdir -p $out/share/java; install -m444 dist/lombok.jar $out/share/java";
  meta = {
    description = "A library that can write a lot of boilerplate for your Java project";
    platforms = stdenv.lib.platforms.all;
    license = stdenv.lib.licenses.mit;
    homepage = https://projectlombok.org/;
    maintainers = [ stdenv.lib.maintainer.CrystalGamma ];
  };
}
```

I ran `sha256sum` on the resulting jar (is there some automated way to test for purity?), and it was different everytime. When I tried to use the `antBuild` function used by `junit`, I got build errors (makes sense, since `junit` is also `meta.broken = true`).

However, I just now found that `antBuild` uses a shellscript function called `canonicalizeJar` (from `build-support/release/functions.sh` which may do exactly what I need it to do. I'll try to integrate it now.

In other matters, the ant build invokes its own dependency manager „Ivy” … is it worth or even wanted to try and replace that with nix dependencies?
