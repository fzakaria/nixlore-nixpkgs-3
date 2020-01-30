From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: init at 1.0.1
Date: Thu, 30 Jan 2020 13:27:35 +0000
Message-ID: <72374.rc372945734@nixpkgs.nixlore.dev>
In-Reply-To: <72374.rc372943848@nixpkgs.nixlore.dev>
References: <72374@nixpkgs.nixlore.dev> <72374.rc372943848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72374#discussion_r372945734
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

Maybe even add a `lib` output too, to explicitly have libraries in there
