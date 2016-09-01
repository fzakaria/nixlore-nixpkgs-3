From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Reworking test infrastructure
Date: Thu, 01 Sep 2016 12:17:46 +0000
Message-ID: <18142.c244061124@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142#issuecomment-244061124
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig 

Thanks for looking at this!
I added a few commits to clean up and give a better idea of what it should look like when finished.

> Which benefit does it have if the tests are defined in the meta attributes?

The benefits I can see of having the tests in meta are:
- obvious one, tests are tied to modules
- it is easy to fetch all the modules tests in release.nix (see `moduleTests` function in `release.nix`)
- there is no need to declare a new option in every module
- not really because of meta, but as a side effect tests and modules are closer on the filesystem

> Having tests in within the meta attributes however won't help for machine-related tests

To be honest I haven't thought at all about machine-related tests for this. 
It is true meta just tie the tests with a module file and knows nothing about the options defined in the module, so it cannot be a great help for machine-related tests.

One approach I can think of (no idea if it is realistic or not), would be to define a function `relevant :: Config -> Bool` in the test, so by passing `config` to it, we can decide if the test is relevant for a particular config.
Then it would just be a matter of collecting all the "relevant" tests for a particular config.

Test pseudo code:

``` nix
{ pkgs, ... } :

{
  name = "foo";

  relevant = config:
    config.services.httpd.enable && elem "proxy_balancer" config.services.httpd.extraModules;

  nodes = {
    # ...
  };

  testScript = ''
    ...
  '';
}
```

`release.nix` pseudo code:

``` nix
  dummyAttrs = { ... };
  moduleTests = (import lib/eval-config.nix { modules = []; }).config.meta.tests;
  relevantTests = config: filterAttrs (k: v: (v dummyAttrs).relevant config) moduleTests;
  testsForMachineA = relevantTests machineAConfig;
```
