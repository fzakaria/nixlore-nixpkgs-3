From: "pniedzwiedzinski" <pniedzwiedzinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: groff PDF driver is broken
Date: Tue, 16 Mar 2021 18:45:07 +0000
Message-ID: <53056.c800516325@nixpkgs.nixlore.dev>
In-Reply-To: <53056@nixpkgs.nixlore.dev>
References: <53056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53056#issuecomment-800516325
X-GitHub-Login: pniedzwiedzinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @stalebot I reminded myself that this bug sucks! So I decided to hack a little bit and try to build it from source. And it works! Pdf just works!

So then I thought "hmm maybe that's some nix issue with symlinking". So I wrapped everything I did from scratch into this derivation:
```nix
{ stdenv, fetchurl, perl, texinfo }:

stdenv.mkDerivation {
  pname = "groff";
  version = "1.22.4";

  src = fetchurl {
    url = "https://ftp.gnu.org/gnu/groff/groff-1.22.4.tar.gz";
    sha256 = "14q2mldnr1vx0l9lqp9v2f6iww24gj28iyh4j2211hyynx67p3p7";
  };

  buildInputs = [ perl texinfo ];

  configurePhase = ''
    ./configure --prefix=$out
  '';
}
```

:partying_face: and it works. So these are a couple of my ideas of what's happening here:
- either my simple derivation produce groff that generates pdfs but has some other hidden problems
- or the official derivation is too complicated and there's some hidden error there

I don't really know `groff` and my experience with this program stops with rendering the larbs manual, so I'm posting this here with hope that somebody will test it through and fix the bug :balloon:
