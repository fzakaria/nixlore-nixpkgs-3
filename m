From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Fri, 18 Dec 2026 02:05:03 +0000
Message-ID: <602133.rc4971935249@nixpkgs.nixlore.dev>
In-Reply-To: <602133.rc4971782323@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.rc4971782323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4971935249
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218020503.-DUxzho3NbMEJHYqHGkMXpsSpTApbziInZ_5viADSP8@z>

> diff --git a/nixos/tests/optee.nix b/nixos/tests/optee.nix
> @@ -66,5 +68,6 @@
>      out = machine.succeed("${pkgs.opensc}/bin/pkcs11-tool --module ${lib.getLib pkgs.optee-client}/lib/libckteec.so --list-token-slots")
>      if out.find("OP-TEE PKCS11 TA") < 0:
>          raise Exception("optee pkcs11 token not found")
> +    machine.succeed("xtest")

xtest is basically an ultimate (and the only official) testing tool which does unit tests, integration tests, regression tests, pkcs11 unit tests and so on, but it actually completes fast

On a real hardware like smartphone it runs for ~2 minutes (I literally run it on cheap smartphones on my job almost every day), so for TCG it will be like 3-5 minutes I guess.
