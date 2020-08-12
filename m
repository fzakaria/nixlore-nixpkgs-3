From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade digikam: 6.2.0 -> 6.4.0
Date: Wed, 12 Aug 2020 02:16:45 +0000
Message-ID: <77581.c672469402@nixpkgs.nixlore.dev>
In-Reply-To: <77581@nixpkgs.nixlore.dev>
References: <77581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77581#issuecomment-672469402
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce with

```nix
let
  nixpkgs = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/eac5ef8aa9c0ddd948b20e83d9d7b37cd0132a81.tar.gz";
    sha256 = "1hf4cc8snllb8wxa4c5rvwrdg892sqcq7p7qjq08i5yfj4ifbn9n";
  }) {};
  cmakelists = nixpkgs.writeText "CMakeLists.txt" ''
    project(foo CXX)
    find_package(exiv2)
  '';

in
nixpkgs.runCommandCC "test" {
  nativeBuildInputs = [ nixpkgs.cmake ];
  buildInputs = [ nixpkgs.exiv2 ];
} ''
  cp ${cmakelists} CMakeLists.txt
  cmake .
  touch $out
''
```

Super weird.
