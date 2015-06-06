From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Include sound samples in Dirt output
Date: Sat, 06 Jun 2015 23:16:11 +0000
Message-ID: <8179.c109657157@nixpkgs.nixlore.dev>
In-Reply-To: <8179@nixpkgs.nixlore.dev>
References: <8179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8179#issuecomment-109657157
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think it could be good. This allows the garbage collector to collect the samples independently from the main package. I'm not sure how well documented the multi-output stuff is yet, but there's some info in https://gist.github.com/vcunat/6139ee17ae1dec684fd3#comment-1318994.

From your angle, it should be basically as simple as saying 

``` nix
mkDerivation {
  outputs = [ "out" "samples" ]; # Or whatever names make sense

  installPhase = ''
    mkdir -p $samples/share/dirt/samples
    cp someSample $samples/share/dirt/samples

    # Do regular stuff with $out
  '';
}
```
