From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pythonPackages.pwntools` needs cross-compiled version of `binutils`
Date: Wed, 19 May 2021 00:11:44 +0000
Message-ID: <87978.c843648780@nixpkgs.nixlore.dev>
In-Reply-To: <87978@nixpkgs.nixlore.dev>
References: <87978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87978#issuecomment-843648780
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those of us that will run into the same kind of issue, and in the waiting of a robust way to deal with this, here is a simplified version of the `shell.nix` I use:
```nix
with import <nixpkgs> { };

let
  binutils_commands = "as ld objcopy readelf";
  armhf-binutils = pkgsCross.armhf-embedded.buildPackages.binutils;

in
  mkShell rec {
    buildInputs = [
      pwntools

      armhf-binutils
      makeWrapper
      which
    ];

    shellHook = ''
      # `pwntools` is `which`ing for Debian looking commands...
      for COMMAND in ${binutils_commands}; do
        makeWrapper "$(which "arm-none-eabihf-$COMMAND")" "arm-linux-gnu-$COMMAND"
      done
      PATH="$(pwd):$PATH"
    '';

    exitHook = ''
      for COMMAND in ${binutils_commands}; do
        rm "arm-linux-gnu-$COMMAND"
      done
    '';
  }
```
