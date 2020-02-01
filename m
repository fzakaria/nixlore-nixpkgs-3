From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: init at 1.0.1
Date: Sat, 01 Feb 2020 02:01:38 +0000
Message-ID: <72374.rc373749829@nixpkgs.nixlore.dev>
In-Reply-To: <72374.rc372943848@nixpkgs.nixlore.dev>
References: <72374@nixpkgs.nixlore.dev> <72374.rc372943848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72374#discussion_r373749829
X-GitHub-Login: infinisil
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

`out` currently includes
```
result
├── lib
│  ├── pkgconfig
│  │  └── tpm2-pkcs11.pc
│  ├── libtpm2_pkcs11.la
│  ├── libtpm2_pkcs11.so -> libtpm2_pkcs11.so.0.0.0
│  ├── libtpm2_pkcs11.so.0 -> libtpm2_pkcs11.so.0.0.0
│  └── libtpm2_pkcs11.so.0.0.0
└── nix-support
   └── propagated-build-inputs
```

The pkgconfig and nix-support bits are development parts. I suggest doing this to split those:
```diff
     (python37.withPackages (ps: [ ps.pyyaml ps.cryptography ps.pyasn1-modules ]))
   ];
 
-  outputs = [ "out" "bin" ];
-  outputBin = "bin";
+  outputs = [ "out" "bin" "dev" ];
 
   dontStrip = true;
   dontPatchELF = true;
```

(and no need to assign `outputBin` because the default is `bin` already)
