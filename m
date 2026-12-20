From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add LOCALE_ARCHIVE to UNSECURE_ENVVARS
Date: Sun, 20 Dec 2026 14:44:33 +0000
Message-ID: <604526.c7888693589@nixpkgs.nixlore.dev>
In-Reply-To: <604526@nixpkgs.nixlore.dev>
References: <604526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604526#issuecomment-7888693589
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220144433.6FhBOzv3Rnl55aaK5V4SCfZcCx6EfS_yrCAqPFVMVC8@z>

Wrote a quick POC showing `secure_getenv` is actually not enough for capability reexec based on your C snippet:
```nix
#! /usr/bin/env nix-build
{
  nixpkgs ? <nixpkgs>,
  system ? builtins.currentSystem,
}:
let
  pkgs = import nixpkgs { inherit system; };
in
pkgs.testers.runNixOSTest {
  name = "locale-archive-wrapper-poc";

  nodes.machine = { lib, pkgs, ... }: {
    security.wrappers.poc-printenv = {
      enable = true;
      owner = "root";
      group = "root";
      setuid = true;
      source = lib.getExe' pkgs.coreutils "printenv";
    };
    security.wrappers.poc-secure-getenv = {
      enable = true;
      owner = "root";
      group = "root";
      capabilities = "cap_setgid+ep"; # random example, any caps work
      source = lib.getExe (
        pkgs.writeCBin "poc-secure-getenv" ''
          #define _GNU_SOURCE
          #include <stdio.h>
          #include <stdlib.h>
          int main(void) {
              char *x = secure_getenv("LOCALE_ARCHIVE");
              printf("LOCALE_ARCHIVE=%s", x);
              return 0;
          }
        ''
      );
    };
    users.users.alice.isNormalUser = true;
  };

  testScript = ''
    machine.wait_for_unit("multi-user.target")

    with subtest("wrapper is executable by everyone"):
        print(machine.succeed("ls -l /run/wrappers/bin/poc-printenv"))
        print(machine.succeed("getcap /run/wrappers/bin/poc-printenv || true"))
        print(machine.succeed("ls -l /run/wrappers/bin/poc-secure-getenv"))
        print(machine.succeed("getcap /run/wrappers/bin/poc-secure-getenv || true"))

    with subtest("secure_getenv ignores LOCALE_ARCHIVE"):
        env = machine.succeed("su - alice -c 'LOCALE_ARCHIVE=/tmp/poc poc-secure-getenv'")
        print(env)
        assert "LOCALE_ARCHIVE=/tmp/poc" not in env, "secure_getenv returned LOCALE_ARCHIVE"

    with subtest("wrapper unsets LOCALE_ARCHIVE"):
        env = machine.succeed("su - alice -c 'LOCALE_ARCHIVE=/tmp/poc poc-printenv'")
        print(env)
        assert "LOCALE_ARCHIVE" not in env, "LOCALE_ARCHIVE still in env"
  '';
}
```
