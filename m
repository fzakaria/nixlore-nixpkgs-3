From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurial: add withPackages
Date: Wed, 26 Feb 2020 23:54:54 +0000
Message-ID: <81100.c591704642@nixpkgs.nixlore.dev>
In-Reply-To: <81100@nixpkgs.nixlore.dev>
References: <81100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81100#issuecomment-591704642
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xavierzwirtz yeah, I understand. It is definitely easier to use when it is bundled.

```
nix-build -E '
  with import ./. {}; 
  runCommand "${mercurial.name}+ext" { 
    buildInputs = [ xorg.lndir makeWrapper ]; 
  } "
  mkdir $out
  lndir ${mercurial} $out
  wrapProgram $out/bin/hg --prefix PYTHONPATH : ${pythonPackages.hg-evolve}/${python.sitePackages}
  "
'
$ ./result/bin/hg --config extensions.evolve= --help | grep evolve
 evolve        solve troubled changesets in your repository
 evolve        extends Mercurial feature related to Changeset Evolution
```
Maybe a function like `mercurial.withPackages` (similar to `python.withPackages`) would make a generic way to add any new extension packages.
