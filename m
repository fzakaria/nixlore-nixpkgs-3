From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing IPv6 privacy extensions for undeclared interfaces
Date: Wed, 27 Feb 2019 13:18:02 +0000
Message-ID: <56306.c467858166@nixpkgs.nixlore.dev>
In-Reply-To: <56306@nixpkgs.nixlore.dev>
References: <56306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56306#issuecomment-467858166
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I refined my test, so that it actually checks for temporary addresses on the interface.
```nix
with import <nixpkgs> {};
lib.mapAttrsToList
  (name: module:
    import <nixpkgs/nixos/tests/make-test.nix> ({ pkgs, ...}:{
      name = "ipv6-use-tempaddr-${name}";
      nodes.machine = module;
      testScript = ''
        $machine->waitForUnit("network.target");
        # this should work, as there should be a temporary address assigned to eth0
        $machine->succeed("ip address show dev eth0 temporary | grep temporary");
      '';
    })
  )
  {

    # this works
    explicit = ({ config, pkgs, lib, ... }:{
        networking.interfaces.eth0.preferTempAddress = true;
      });

    # this also works, despite the option being not explicitly set
    implicitWithDefinedAttribute = ({ config, pkgs, lib, ... }:{
        networking.interfaces.eth0 = {};
      });

    # this works not :(
    default = ({ config, pkgs, lib, ... }:{
        boot.kernel.sysctl."net.ipv6.conf.default.use_tempaddr" = 2;
      });

    # this works not :(
    implicit = ({ config, pkgs, lib, ... }:{
      });

  }

```
```terminal
$ nix build -f ipv6-test.nix --keep-going
...
[7 built (2 failed), 0.0 MiB DL]
error: build of '/nix/store/9h81kw8wkwbjllpqgk4picg83bg958ab-vm-test-run-ipv6-use-tempaddr-implicit.drv', '/nix/store/sprqr5jqqpf2bmf0wsr33xh3b7h2dc2c-vm-test-run-ipv6-use-tempaddr-default.drv' failed
```
@lheckemann Setting `boot.kernel.sysctl."net.ipv6.conf.default.use_tempaddr"` doesn't solve the issue as seen in the `default` test. I guess the reason for that is the same @rnhmjoj
explained in https://github.com/NixOS/nixpkgs/issues/56306#issuecomment-466796881.

@vcunat Now I get what you meant with the short addresses. I agree that the short address is not problematic and I guess that it was assigned by DHCPv6 which I have no clue about. However on networks where SLAAC is used for address assignment, one needs a `temporary` address to have privacy.
