From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: init at 1.0.1
Date: Sat, 01 Feb 2020 06:58:57 +0000
Message-ID: <72374.rc373763154@nixpkgs.nixlore.dev>
In-Reply-To: <72374.rc372943848@nixpkgs.nixlore.dev>
References: <72374@nixpkgs.nixlore.dev> <72374.rc372943848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72374#discussion_r373763154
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

Okay, I've integrated the requested changes. Now there are three outputs:

- ```
  nix/store/452rf48l51c6rcybc217pclcyav9jdlx-tpm2-pkcs11-1.0.1
  └── lib
      ├── libtpm2_pkcs11.la
      ├── libtpm2_pkcs11.so -> libtpm2_pkcs11.so.0.0.0
      ├── libtpm2_pkcs11.so.0 -> libtpm2_pkcs11.so.0.0.0
      └── libtpm2_pkcs11.so.0.0.0
  ```
- ```
  /nix/store/57ic3dsidp6lm4g1wn5h1d76xl0dlwqn-tpm2-pkcs11-1.0.1-dev
  ├── lib
  │   └── pkgconfig
  │       └── tpm2-pkcs11.pc
  └── nix-support
      └── propagated-build-inputs
  ```
- ```
  /nix/store/16xlkaw49ayl10zi6wsbkja44qf3mbbf-tpm2-pkcs11-1.0.1-bin
  ├── bin
  │   └── tpm2_ptool
  └── share
      └── tpm2_pkcs11
          ├── tpm2_pkcs11
          │   ├── tpm2_ptool.py
          │   └── [...]
          ├── tpm2_ptool.py
          └── [...]
  ```

Good to know that this is the right(TM) way to do it.
