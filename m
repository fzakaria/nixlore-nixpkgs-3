From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfsm: init at 0.1pre1869_f70c3c5
Date: Sun, 16 Jun 2019 18:35:39 +0000
Message-ID: <63229.c502475417@nixpkgs.nixlore.dev>
In-Reply-To: <63229@nixpkgs.nixlore.dev>
References: <63229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63229#issuecomment-502475417
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, nice! I should have made a pull request for the local recipe I wrote a while back, but I think you've covered everything I had, as well as stuff I missed. Just in case, though, here's what I was using:
```
with import <nixpkgs> {};

let
  # local bmake recipe elided, I'll post that in a separate issue
in stdenv.mkDerivation rec {
  name = "libfsm";

  src = fetchFromGitHub {
    owner = "katef";
    repo = "libfsm";
    rev = "caf1a0d664d404b5fe06b77fa8372f3262444c4f";
    fetchSubmodules = true;
    sha256 = "1rabwqy07d1vs0pf1nq5cshcg6ip11yl660cr4hynsaraq47h8gs";
  };

  nativeBuildInputs = [ bmake ];

  buildPhase = "bmake -r";
  installPhase = "bmake PREFIX=$out install";
}
```
