From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_gpu: init at 20190124
Date: Mon, 08 Jul 2019 07:55:19 +0000
Message-ID: <63608.c509120063@nixpkgs.nixlore.dev>
In-Reply-To: <63608@nixpkgs.nixlore.dev>
References: <63608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63608#issuecomment-509120063
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse My use-case is slightly more complex, as I use this library in a cython module (i.e. I'm not using it from C directly). However, the following derivation compiles the file you mentioned (assuming your local nixpkgs repo lies below `/home/aanderse/nixpkgs` of course :D)

```
let pkgs = import /home/aanderse/nixpkgs {};
in pkgs.stdenv.mkDerivation {
  name = "aanderse-test";
  src = ./.;
  buildInputs = [ pkgs.SDL2 pkgs.SDL_gpu ];
  phases = [ "unpackPhase" "buildPhase" "installPhase" ];
  buildPhase = ''
    gcc test.cpp -o aanderse-test -I${pkgs.SDL2.dev}/include/SDL2 -I${pkgs.SDL_gpu}/include/SDL2
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp aanderse-test $out/bin
  '';
}
```
