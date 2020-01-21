From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: init at 1.0.1
Date: Tue, 21 Jan 2020 14:23:49 +0000
Message-ID: <72374.rc369029098@nixpkgs.nixlore.dev>
In-Reply-To: <72374.patch.e2ad8ef8cf30@nixpkgs.nixlore.dev>
References: <72374@nixpkgs.nixlore.dev> <72374.patch.e2ad8ef8cf30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72374#discussion_r369029098
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tpm2-pkcs11/default.nix b/pkgs/misc/tpm2-pkcs11/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +        glibc
> +        libyaml
> +      ]
> +    );
> +  in ''
> +    patchelf \
> +      --set-rpath ${rpath} \
> +      ${lib.optionalString abrmdSupport "--add-needed ${lib.makeLibraryPath [tpm2-abrmd]}/libtss2-tcti-tabrmd.so"} \

Somehow, just setting the `RPATH` (or rather `RUNPATH`) to include the required TCTI shared libraries for TPM communication does not appear to work when the modified file is itself loaded as a shared library. I am quite sure this once used to work for me.

However, adding the TCTIs as a `NEEDED` library appears to work. I have still included those in the shared object's `RUNPATH`. Is this the *correct* way to do this?
