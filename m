From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the google-cloud-sdk package
Date: Wed, 06 May 2015 01:54:17 +0000
Message-ID: <7717.c99285758@nixpkgs.nixlore.dev>
In-Reply-To: <7717@nixpkgs.nixlore.dev>
References: <7717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7717#issuecomment-99285758
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think something like this would do (though I haven't tested it yet):

``` nix
{stdenv, lib, fetchurl, python27, makeWrapper, crcmod ? null}:

# crcmod improves the performance of gsutil

stdenv.mkDerivation rec {
  version = "0.9.58";
  name = "google-cloud-sdk-${version}";

  src = fetchurl {
    url = "https://dl.google.com/dl/cloudsdk/release/packages/google-cloud-sdk-coretools-linux-static-20150429151447.tar.gz";
    sha256 = "0sak1fmm7z7ry1k2r67a13mpgi55rbnx81s0y0xhd86dm5aw4f48";
  };

  buildInputs = [python27 makeWrapper];

  phases = [ "unpackPhase" "buildPhase" "fixupPhase" ];

  installPhase = ''
    mkdir -p "$out"

    # create wrappers with correct env
    for program in gcloud bq gsutil git-credential-gcloud.sh; do
      programPath="$out/google-cloud-sdk/bin/$program"
      wrapper="$out/bin/$program"
      ${if (crcmod != null) then ''
      extraArgs="--prefix PYTHONPATH : ${crcmod}/${python27.sitePackages}"
      '' else ''
      extraArgs=""
      ''};
      makeWrapper "$programPath" "$wrapper" \
          --set CLOUDSDK_PYTHON "${python27}/bin/python" \
          $extraAgs
    done

    # install man pages
    mv "$out/google-cloud-sdk/help/man" "$out"

    # setup bash completion
    mkdir -p "$out/etc/bash_completion.d/"
    mv "$out/google-cloud-sdk/completion.bash.inc" "$out/etc/bash_completion.d/gcloud.inc"
  '';

  meta = with lib; {
    description = "Tools for the google cloud platform";
    longDescription = "The Google Cloud SDK. This package has the programs: gcloud, gsutil, and bq";
    homepage = "https://cloud.google.com/sdk/";
    maintainers = with maintainers; [stephenmw];
    platforms = platforms.all;
  };
}
```
