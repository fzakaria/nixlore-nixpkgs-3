From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: icoutils' extresso missing perl dependencies
Date: Wed, 01 Jun 2016 12:30:04 +0000
Message-ID: <15894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15894
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

icoutils' extresso missing perl dependencies.
### Steps to reproduce

install pkgs.icoutils and execute "extresso" in shell.
## Technical details

This works(icoutils/default.nix):

```
{ stdenv, fetchurl, libpng, perl, perlPackages, makeWrapper }:

stdenv.mkDerivation rec {
  name = "icoutils-0.31.0";

  src = fetchurl {
    url = "mirror://savannah/icoutils/${name}.tar.bz2";
    sha256 = "0wdgyfb1clrn3maq84vi4vkwjydy72p5hzk6kb9nb3a19bbxk5d8";
  };

  perlLibs = [perlPackages.LWP];

  patchPhase = ''
    patchShebangs extresso/extresso
    patchShebangs extresso/extresso.in
    patchShebangs extresso/genresscript
    patchShebangs extresso/genresscript.in
  '';

  buildInputs = [ makeWrapper libpng ];

  propagatedBuildInputs = [ libpng perl perlPackages.LWP ];

  postFixup = "wrapProgram $out/bin/extresso --prefix PERL5LIB : $PERL5LIB";

  meta = {
    homepage = http://www.nongnu.org/icoutils/;
    description = "Set of  programs to deal with Microsoft Windows(R) icon and cursor files";
    license = stdenv.lib.licenses.gpl3Plus;
    platforms = with stdenv.lib.platforms; linux;
  };
}
```
- NixOS 16.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15894
