From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to `unbreak` haskellPackages.ip ?
Date: Sat, 25 May 2019 15:48:15 +0000
Message-ID: <62043.c495928178@nixpkgs.nixlore.dev>
In-Reply-To: <62043@nixpkgs.nixlore.dev>
References: <62043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62043#issuecomment-495928178
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~
        overrides = haskellPackagesNew: hold: rec {
          hspec = hold.hspec_2_7_1;
          hspec-core = hold.hspec-core_2_7_1;
          hspec-discover = hold.hspec-discover_2_7_1;
          QuickCheck = hold.QuickCheck_2_13_1;
          # QuickCheck = haskellPackagesOld.QuickCheck_2_13_1;
          # ip_1_5_0 = haskellPackagesOld.ip_1_5_0.override { };
        };
~~~

If you override `ip = hold.ip_1_5_0`, then the build should succeed. `hspec` is a difficult package to replace because it consists of a whole zoo of sub-packages which have mutually recursive dependencies on each other. `configuration-common.nix` fixes those issues for the default versions but not for the latest ones.
