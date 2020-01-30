From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: init at 1.0.1
Date: Thu, 30 Jan 2020 13:20:21 +0000
Message-ID: <72374.rc372942190@nixpkgs.nixlore.dev>
In-Reply-To: <72374.patch.e2ad8ef8cf30@nixpkgs.nixlore.dev>
References: <72374@nixpkgs.nixlore.dev> <72374.patch.e2ad8ef8cf30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72374#discussion_r372942190
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tpm2-pkcs11/default.nix b/pkgs/misc/tpm2-pkcs11/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256:06kpf730al50xv1q53ahycky3im23ysrqp40libls4k24zxs9ha2";
> +  };
> +
> +  patches = lib.singleton
> +    (writeText "${pname}-${version}-configure-ac-version.patch"
> +      (builtins.replaceStrings ["VERSION"] [version]
> +        (builtins.readFile ./0001-configure-ac-version.patch)));

You can use `pkgs.substituteAll { src = ./foo.patch; VERSION = version; }` instead, using `@VERSION@` in the patch then.
