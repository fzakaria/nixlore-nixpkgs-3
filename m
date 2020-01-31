From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: init at 1.0.1
Date: Fri, 31 Jan 2020 17:06:57 +0000
Message-ID: <72374.rc373586366@nixpkgs.nixlore.dev>
In-Reply-To: <72374.rc372943848@nixpkgs.nixlore.dev>
References: <72374@nixpkgs.nixlore.dev> <72374.rc372943848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72374#discussion_r373586366
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tpm2-pkcs11/default.nix b/pkgs/misc/tpm2-pkcs11/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +  buildInputs = [
> +    tpm2-tss tpm2-tools opensc openssl sqlite libyaml
> +    (python37.withPackages (ps: [ ps.pyyaml ps.cryptography ps.pyasn1-modules ]))
> +  ];
> +
> +  outputs = [ "out" "tools" ];
> +  outputBin = "tools";

Currently, only the library is installed in the `out` output, no other bits. The only output containing any executables is in `tools`. I can change this to `bin` for sure. Is a `dev` output required then?

The library now has two outputs, "out" containing only the library, and "bin" containing only the tools. It works out of the box in `nix-shell`, as a build input and using the `getLib`.
