From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Mon, 16 Nov 2020 14:53:33 +0000
Message-ID: <64319.rc524326426@nixpkgs.nixlore.dev>
In-Reply-To: <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r524326426
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      rev = "70163975eee5a76b45a1ca4016bfafebc9b57e07";
> +      sha256 = "1zwnpxbqk6c0694sdmcxymivnpfc7hl2by6411n6vjxinavlpqz4";
> +    };
> +
> +    buildInputs = [python git cmake libffi llvmPackages_5.llvm makeWrapper zlib];
> +
> +    buildPhase = ''
> +      cp -r ${clingSrc} ./tools/cling

```suggestion
      cp -r $clingSrc ./tools/cling
```

This allows to easily override `clingSrc` in the `overrideAttrs`
