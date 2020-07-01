From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS python tests intermittently fail with Fatal Python error
Date: Wed, 01 Jul 2020 00:14:13 +0000
Message-ID: <86889.c652112815@nixpkgs.nixlore.dev>
In-Reply-To: <86889@nixpkgs.nixlore.dev>
References: <86889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86889#issuecomment-652112815
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well darn, I'd been redirecting stdout to stderr to see test progress in real time, but with `machine.succeed("... >&2")` now, this leads to hung tests.

This is easily reproducible with the test below.  With 1000 iterations, it passes.  With 2000 iterations, it produces the `could not acquire lock` error (though adding a `time.sleep(1)` at the end of the script eliminates the problem).  With 3000 iterations or anything higher, regardless of sleeps, the test hangs.

    let
      usePython = true;

      driver =
        if usePython
        then <nixpkgs/nixos/tests/make-test-python.nix>
        else <nixpkgs/nixos/tests/make-test.nix>;

      test = import driver {
        name = "nixos-log-flooding-test";

        machine = { pkgs, ... }: {
          environment.systemPackages = [
            (pkgs.writeScriptBin "do-test" ''
              seq 2000 | while read N; do
                echo "************************************************** $N"
              done
            '')
          ];
        };

        testScript = if usePython then ''
          machine.succeed("do-test >&2")
        '' else ''
          $machine->succeed("do-test >&2");
        '';
      };
    in test
