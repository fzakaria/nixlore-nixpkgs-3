From: "arcadio" <arcadio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: init at 2.5.3a
Date: Tue, 23 Jan 2018 13:12:12 +0000
Message-ID: <34156.rc163237631@nixpkgs.nixlore.dev>
In-Reply-To: <34156.rc163093187@nixpkgs.nixlore.dev>
References: <34156@nixpkgs.nixlore.dev> <34156.rc163093187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34156#discussion_r163237631
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/star/default.nix b/pkgs/applications/science/biology/star/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = version;
> +    sha256 = "1fd9xl7i1zxgsxn2qf6gz8s42g2djm29qmp6qb35d8nnxh8ns54x";
> +  };
> +
> +  buildInputs = [ zlib ];
> +
> +  buildPhase = ''
> +    cd source

I had tried `sourceRoot = "source"` already, but it didn't work. I might be missing something entirely obvious as I'm migrating packages from Guix, and there are some subtle differences.

Note that STAR has a `source` directory, which shows up inside Nix-created `source` after unpacking. This is the derivation I'm using, which works fine:

```nix
{ stdenv, fetchFromGitHub, zlib }:

stdenv.mkDerivation rec {
  name = "star-${version}";
  version = "2.5.3a";

  src = fetchFromGitHub {
    repo = "STAR";
    owner = "alexdobin";
    rev = version;
    sha256 = "1fd9xl7i1zxgsxn2qf6gz8s42g2djm29qmp6qb35d8nnxh8ns54x";
  };

  sourceRoot = "source/source";
  
  postPatch = "sed 's:/bin/rm:rm:g' -i Makefile";
  
  buildInputs = [ zlib ];
  
  buildPhase = "make STAR STARlong";

  installPhase = ''
    mkdir -p $out/bin
    cp STAR STARlong $out/bin
  '';
  
  meta = with stdenv.lib; {
    description = "Spliced Transcripts Alignment to a Reference";
    homepage = https://github.com/alexdobin/STAR;
    license = licenses.gpl3Plus;
    platforms = platforms.linux;
    maintainers = [ maintainers.arc ];
  };
}
```
