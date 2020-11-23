From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package mcomix3
Date: Mon, 23 Nov 2020 16:21:24 +0000
Message-ID: <75028.c732267900@nixpkgs.nixlore.dev>
In-Reply-To: <75028@nixpkgs.nixlore.dev>
References: <75028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75028#issuecomment-732267900
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to adopt mcomix @worldofpeace, and take you up on your offer to help, if it still stands.
The mcomix devs seem not very happy about meson or any other build system, so I tried without. What I got so far is:
```nix
{ stdenv
, fetchFromGitHub
, python3Packages
# Recommended Dependencies:
, unrar
, p7zip
, lhasa
, mupdf
}:

python3Packages.buildPythonApplication rec {
  pname = "mcomix3";
  version = "1.2.1+git20201015";

  # fetch from github because no official release on pypi and no build system
  src = fetchFromGitHub {
    repo   = "mcomix3";
    # Use my own fork for now because of https://github.com/multiSnow/mcomix3/pull/126
    owner = "con-f-use";
    rev = "3ce83b6c68d85ade4bd4b8c0562abed5f4f8d389";
    sha256 = "0q9xgl60ryf7qmy5vgzgfry4rvw5j9rb4d1ilxmpjmvm7dd3fm2k";
    #owner  = "multiSnow";
    #rev    = "c5afd3707a1861ddf66eae889c425a5354131e70";
    #sha256 = "1bi0rqmy51jrfn0nj7d51b37szmqnh2v3hcg07xy60fy10clqbdi";
  };

  LC_ALL = "en_US.UTF-8";

  format = "other";

  installPhase = ''
    python installer.py --srcdir=mcomix
    mkdir -p $out/bin
    mv target/mcomix/* $out/bin
  '';
  # ToDo: .desktop, icons, man

  propagatedBuildInputs = (with python3Packages; [ pillow pygobject3 pycairo ])
                          ++ [ unrar p7zip lhasa mupdf ];

  meta = with stdenv.lib; {
    description = "User-friendly, customizable image viewer, specifically designed to handle comic books and manga supporting a variety of container formats (including CBR, CBZ, CB7, CBT, LHA and PDF)";
    homepage = "https://github.com/multiSnow/mcomix3";
    changelog = "https://github.com/multiSnow/mcomix3/blob/gtk3/ChangeLog";
    license = licenses.gpl2;
    maintainers = [ "con-f-use <con-f-use@gmx.net>" ];
    platforms = platforms.all;
  };
}
```
but there seems to be a problem with `PangoCairo` and/or pygobject, that I don't know how to resolve:
```
17:19:14 [MainThread] ERROR: You do not have the required versions of GTK+ 3.0 installed.
Traceback (most recent call last):
  File "/nix/store/1bw11yq732hmc2hlbgw5q7j64m34i10i-mcomix3-1.2.1+gc5afd370/bin/mcomix/run.py", line 116, in run
    require_version('PangoCairo', '1.0')
  File "/nix/store/4rzakn394b7mfm26hjs7j8xs2liyid9c-python3.8-pygobject-3.36.1/lib/python3.8/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace PangoCairo not available
```
This is with a special debug version, I think the message about GTK+ 3.0 might be a red herring.
