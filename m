From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Pass shellcheck and other cleanups
Date: Wed, 02 Aug 2017 18:48:33 +0000
Message-ID: <27879.rc130963203@nixpkgs.nixlore.dev>
In-Reply-To: <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
References: <27879@nixpkgs.nixlore.dev> <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27879#discussion_r130963203
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -1,26 +1,41 @@
>  hardeningFlags=(fortify stackprotector pic strictoverflow format relro bindnow)
> -hardeningFlags+=("${hardeningEnable[@]}")
> +# Intentionally word-split in case 'hardeningEnable' is defined in Nix.
> +hardeningFlags+=(${hardeningEnable[@]})

Semantics change, but all the flags are sans-whitespace so it seems fine.
