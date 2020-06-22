From: "pasviegas" <pasviegas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ballerina
Date: Mon, 22 Jun 2020 18:15:40 +0000
Message-ID: <52264.c647692412@nixpkgs.nixlore.dev>
In-Reply-To: <52264@nixpkgs.nixlore.dev>
References: <52264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52264#issuecomment-647692412
X-GitHub-Login: pasviegas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not an Nix expert, but this is what I personally use as my nix-shell for Ballerina.

I tried to follow the [Homebrew formula](https://github.com/Homebrew/homebrew-core/blob/master/Formula/ballerina.rb).
```nix
with import <nixpkgs> { };

let
  ballerina = stdenv.mkDerivation {
    name = "ballerina";

    src = fetchzip {
      url = "https://dist.ballerina.io/downloads/1.2.4/ballerina-1.2.4.zip";
      sha256 = "0lr0c7p2w04s9l48lhl39nz5s6fvq9ncq5l02jys7bx4mlqbca2z";
    };

    installPhase = ''
      # Make the output directory
      mkdir -p $out/bin

      # Remove windows files
      rm bin/*.bat

      # Copy the script there and make it executable
      cp -pR * $out
      chmod +x $out/bin/ballerina
    '';
  };
in mkShell { buildInputs = [ jdk8 ballerina ]; }
```
Hope this helps 😄
