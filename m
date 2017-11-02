From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio fails to upload
Date: Thu, 02 Nov 2017 23:00:39 +0000
Message-ID: <31136.c341583097@nixpkgs.nixlore.dev>
In-Reply-To: <31136@nixpkgs.nixlore.dev>
References: <31136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31136#issuecomment-341583097
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably could be fixed by adding `readline62` to https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/arduino/platformio/chrootenv.nix `targetPkgs`. Not sure if it needs `multiPkgs` at all.

I don't have an Arduino, could you please check the following?

Save this as `platformio.nix`:
```
{ stdenv, buildFHSUserEnv }:

buildFHSUserEnv {
  name = "platformio";

  targetPkgs = pkgs: with pkgs; [
    pythonPackages.python
    pythonPackages.setuptools
    pythonPackages.pip
    pythonPackages.bottle
    pythonPackages.platformio
    readline62
    zlib
  ];

  meta = with stdenv.lib; {
    description = "An open source ecosystem for IoT development";
    homepage = http://platformio.org;
    maintainers = with maintainers; [ mog ];
    license = licenses.asl20;
    platforms = with platforms; linux;
  };

  runScript = "platformio";
}
```
And build it with `nix-build -E "with import <nixpkgs> {}; callPackage ./platformio.nix {}"`. Check if it uploads now with `result/bin/platformio run -t upload`.
