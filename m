From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add 'extraQemuOpts' to makeTest
Date: Sun, 18 Dec 2016 09:56:25 +0000
Message-ID: <21098.c267812455@nixpkgs.nixlore.dev>
In-Reply-To: <21098@nixpkgs.nixlore.dev>
References: <21098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21098#issuecomment-267812455
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, it's already possible to do this by setting `virtualisation.qemu.options` within a VM's config.
```
{ system ? builtins.currentSystem }:

with import (<nixpkgs> + "/nixos/lib/testing.nix") { inherit system; };
with import (<nixpkgs> + "/nixos/lib/qemu-flags.nix");
with pkgs.lib;

{
  nested_kvm_ok = makeTest {
    name = "nested-kvm-ok";

    machine = { config, pkgs, lib, nodes, ... }:
    {
      boot.kernelModules = [ "kvm-intel" ];
      virtualisation.memorySize = 768;
      virtualisation.diskSize = 2048;
      ####### VVV magic is happening there
      virtualisation.qemu.options = ["-cpu qemu64,+vmx"];
    };

    testScript = ''
      startAll;
      $machine->succeed("grep vmx /proc/cpuinfo");
    '';
  };

  nested_kvm_fail = makeTest {
    name = "nested-kvm-ok";
    machine = { config, pkgs, lib, nodes, ... }:
    {
      boot.kernelModules = [ "kvm-intel" ];
      virtualisation.memorySize = 768;
      virtualisation.diskSize = 2048;
    };

    testScript = ''
      startAll;
      $machine->fail("grep vmx /proc/cpuinfo")
    '';
  };
}
```
