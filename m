From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging gpgme python bindings: how to run ./configure while creating the python package
Date: Sat, 14 Oct 2017 11:01:16 +0000
Message-ID: <30392.c336627575@nixpkgs.nixlore.dev>
In-Reply-To: <30392@nixpkgs.nixlore.dev>
References: <30392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30392#issuecomment-336627575
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps something like this? I had to tweak some paths for the includes, as the setup.py isn't compatible with the split derivations of gpgme and libgpgerror.


    { stdenv, buildPythonPackage, gpgme, libgpgerror, swig2 }:
    
    buildPythonPackage rec {
      version = "1.9.0";
      pname = "pgpgme";
      name = "${pname}-${version}";
    
      src = "${gpgme.src}";
    
      buildInputs = [ libgpgerror gpgme swig2 ];
    
      preConfigure = ''
        ./configure --enable-languages=python
        cd lang/python
        substituteInPlace setup.py \
          --replace \
          'gpg_error_prefix = getconfig("prefix", config=gpg_error_config)[0]' \
          'gpg_error_prefix = "${libgpgerror.dev}"' \
          --replace \
          'gpgme_h = ""' \
          'gpgme_h = "${gpgme.dev}/include/gpgme.h"'
      '';
    }
