From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jacket: init at 0.46.1
Date: Thu, 03 Dec 2026 20:58:40 +0000
Message-ID: <596871.rc4791405689@nixpkgs.nixlore.dev>
In-Reply-To: <596871.patch.1673f8f27889@nixpkgs.nixlore.dev>
References: <596871@nixpkgs.nixlore.dev> <596871.patch.1673f8f27889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596871#discussion_r4791405689
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203205840.tl4EHnWt8C00XWOGTxzM0lOrFmXCjPwKAz30dtVQm7U@z>

> diff --git a/pkgs/by-name/ja/jacket/package.nix b/pkgs/by-name/ja/jacket/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    runHook preInstallCheck
> +    export JAIC_CACHE_DIR=$TMPDIR/jaic-cache
> +    work=$(mktemp -d)
> +    cp examples/compile-time-record/main.jai "$work/record.jai"
> +    pushd "$work"
> +    printf '#import "Basic";\nmain :: () { print("hello from nix\\n"); }\n' > hello.jai
> +    $out/bin/jacket --version | grep -F '${finalAttrs.version}'
> +    $out/bin/jailsp --version | grep -F '${finalAttrs.version}'

we have the `versionCheckHook` for this.
