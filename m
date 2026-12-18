From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Fri, 18 Dec 2026 01:44:37 +0000
Message-ID: <602133.rc4971782323@nixpkgs.nixlore.dev>
In-Reply-To: <602133.patch.679055260c91@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.patch.679055260c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4971782323
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218014437.xpsz_C1FzucLW42B8suuquYwrgIr_SHiXPLJo5uFVCo@z>

> diff --git a/nixos/tests/optee.nix b/nixos/tests/optee.nix
> @@ -66,5 +68,6 @@
>      out = machine.succeed("${pkgs.opensc}/bin/pkcs11-tool --module ${lib.getLib pkgs.optee-client}/lib/libckteec.so --list-token-slots")
>      if out.find("OP-TEE PKCS11 TA") < 0:
>          raise Exception("optee pkcs11 token not found")
> +    machine.succeed("xtest")

Do we know how long these tests take? What do these tests cover?

Testing OP-TEE relies on running QEMU in TCG mode, so AFAIK they aren't hardware accelerated.

nixpkgs typically does run tests for packages (via doCheck) but these have smaller closures than a NixOS VM test, so will get invalidated less frequently. 

I'm not sure if this is a problem in practice but the combination of "TCG x large closure x many tests" feels risky.

A broken OP-TEE can break machines, so it would be nice to have some tests (beyond our single simple test). Is there a smaller set of tests that we can run instead?
