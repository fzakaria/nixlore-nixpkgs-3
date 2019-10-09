From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jtc
Date: Wed, 09 Oct 2019 19:31:54 +0000
Message-ID: <70878.c540154600@nixpkgs.nixlore.dev>
In-Reply-To: <70878@nixpkgs.nixlore.dev>
References: <70878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70878#issuecomment-540154600
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have never contributed a derivation before, but here is my attempt:
```nix
  jtc = pkgs.stdenv.mkDerivation rec {
    pname = "jtc";
    name = "${pname}-${version}";
    version = "1.74";
    buildInputs = with pkgs; [ gcc glibc.static ];
    src = pkgs.fetchFromGitHub {
      sha256 = "04hzamgs4k0x58cf4dw0a46kyw79yvcd5vazbklbjl6ap3rmnrx3";
      rev = "94e6c7526ef357f5e40f1d10fb3e1e4fb72d8de5";
      repo = "jtc";
      owner = "ldn-softdev";
    };
    buildPhase = ''
      c++ -o jtc -Wall -std=gnu++14 -static -Ofast jtc.cpp
    '';
    installPhase = ''
      mkdir -p "$out/bin"
      cp ./jtc "$out/bin/"
    '';
  };
```
It works on my machine.
