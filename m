From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: ensure CMAKE_SYSTEM_NAME=Windows on mingw cross builds
Date: Mon, 17 Sep 2018 09:08:55 +0000
Message-ID: <46773.c421937197@nixpkgs.nixlore.dev>
In-Reply-To: <46773@nixpkgs.nixlore.dev>
References: <46773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46773#issuecomment-421937197
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, here's the shell.nix file I used for testing:
```nix
with import <nixpkgs> {};
{
  my-env = pkgs.stdenv.mkDerivation {
    name = "my-env";
    buildInputs = [
      pkgs.pkgsCross.mingwW64.brotli
    ];
  };
}
```
