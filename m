From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Best practice for packaging a Pharo application?
Date: Fri, 06 Jan 2017 14:22:07 +0000
Message-ID: <21715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21715
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have started working on a Pharo-based application ([Studio](http://github.com/studio/studio)) that I would like to build and install with Nix.

Question is: How should I build the Pharo image for my application?

I see options:

1. Build the image outside the Nix ecosystem (Pharo seems to use Bintray?) and import with `fetchurl`.
2. Get a close ancestor of the image I want (e.g. Moose-6.0) with `fetchurl` and then use Nix to add my own packages from source.
3. Get a basic image (e.g. Pharo-5.0) and add all relevant packages from the Pharo universe.

I am wondering which is most appropriate?

Seems like (1) would work and is the path of least resistance. With (2) I could have Hydra build images when I push changes which seems appealing. With (3) I would have all dependencies tracked with Nix but this may be a huge amount of work to replicate the existing inter-package dependencies in Nix.

Thoughts or experience reports would be welcome! cc @DamienCassou 

Relatedly: I wrote a little Nix expression for downloading a Pharo image and running code. I am a little confused that it seems to take 20 seconds to run a trivial expression. Could be due to e.g. special startup code that the image runs the first time on a new machine?

```nix
{ stdenv, fetchurl, unzip, runCommand, pharo-vm5 }:

with stdenv;

rec {
  pharo-50-image = mkDerivation rec {
    name = "pharo-image-5.0";

    buildInputs = [ unzip ];

    src = fetchurl {
	name = "pharo-image-5.0-50765.zip";
	url = "http://files.pharo.org/image/50/50765.zip";
	sha256 = "00hkxcj5kcdbp5kxk2b94bk811w1g2z620xq744gx7msh3kvlacc";
    };

    unpackPhase = ''
      unzip $src
    '';

    installPhase = ''
      mkdir -p $out
      cp *.image *.changes $out/
      ln -s $out/*.image $out/Pharo.image
      ln -s $out/*.changes $out/Pharo.changes
    '';
  };

  test = runCommand "test" { buildInputs = [ pharo-vm5 ]; } ''
    pharo-nox ...
  '';
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21715
