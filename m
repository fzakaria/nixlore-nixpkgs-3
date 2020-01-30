From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: init at 1.0.1
Date: Thu, 30 Jan 2020 13:26:28 +0000
Message-ID: <72374.rc372945152@nixpkgs.nixlore.dev>
In-Reply-To: <72374.patch.e2ad8ef8cf30@nixpkgs.nixlore.dev>
References: <72374@nixpkgs.nixlore.dev> <72374.patch.e2ad8ef8cf30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72374#discussion_r372945152
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tpm2-pkcs11/default.nix b/pkgs/misc/tpm2-pkcs11/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      ${lib.optionalString abrmdSupport "--add-needed ${lib.makeLibraryPath [tpm2-abrmd]}/libtss2-tcti-tabrmd.so"} \
> +      --add-needed ${lib.makeLibraryPath [tpm2-tss]}/libtss2-tcti-device.so \
> +      $out/lib/libtpm2_pkcs11.so.0.0.0
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $tools/bin
> +    mv ./tools/* $tools/

You can move this to `$bin/share/libtpm2_pkcs11` or so instead as good practice (to not litter top-level directories)
