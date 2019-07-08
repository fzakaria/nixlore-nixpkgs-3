From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a package for Rubinius.
Date: Mon, 08 Jul 2019 19:43:43 +0000
Message-ID: <64457.c509364516@nixpkgs.nixlore.dev>
In-Reply-To: <64457@nixpkgs.nixlore.dev>
References: <64457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64457#issuecomment-509364516
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I played a bit with the derivation and got something that gets a bit further in compiling:

```nix
{ clangStdenv, fetchurl, llvm, openssl, bundlerEnv, git, which }:

let env = bundlerEnv {
  name = "rubinius-env";

  gemfile = ./Gemfile;
  lockfile = ./Gemfile.lock;
  gemset = ./gemset.nix;
};

in clangStdenv.mkDerivation rec {
  name = "rubinius-${version}";
  version = "4.3";

  src = fetchurl {
    url = "https://github.com/rubinius/rubinius/releases/download/v${version}/${name}.tar.bz2";
    sha512 = "27033e1529c5c85f387af47d6cfadab4d55fd8214eda33670d43b8214cdb8a0c887f5343e7cda84483988430cb7808d80a7574d3d4b713cadaeecf97ebc70b69";
  };

  doCheck = true;

  nativeBuildInputs = [ env.wrappedRuby env which llvm git openssl ];

  patchPhase = ''
    patchShebangs .
  '';

  configurePhase = ''
    ruby configure
  '';

  buildPhase = ''
    ./build.sh
  '';

  installPhase = ''
    mkdir -p $out
    cp -r $src $out
  '';

  CXXFLAGS = "-Wno-unused-command-line-argument";

 meta = with clangStdenv.lib; {
  description = "Rubinius is a modern language platform that supports a number of programming languages, including Ruby";
  homepage = https://github.com/rubinius/rubinius;
  license = with licenses; [ mpl20 bsd3 ];
  paltforms = platforms.linux;
 };
}
```
