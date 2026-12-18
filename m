From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: 1.22.3 -> 1.22.5
Date: Fri, 18 Dec 2026 20:41:22 +0000
Message-ID: <602590.rc4983036821@nixpkgs.nixlore.dev>
In-Reply-To: <602590.patch.46338ad9157c@nixpkgs.nixlore.dev>
References: <602590@nixpkgs.nixlore.dev> <602590.patch.46338ad9157c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602590#discussion_r4983036821
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218204122.QcuXAltEFSUW_wvHzZJw_7tAFRkhwIk6bNL72OahldY@z>

> diff --git a/pkgs/by-name/kr/krb5/package.nix b/pkgs/by-name/kr/krb5/package.nix
> @@ -34,22 +34,16 @@
> [...]
> +    hash = "sha256-tGqZpeVuqPAn6TFd0KFJ83tyJX1Wxh1BXWKT1DZ09D0=";
>    };
>  
> -  patches = [
> -    # krb5 1.22.3 uses `secure_getenv` if available and falls back when it’s not. Unfortunately, this fallback is not
> -    # linked everywhere it’s needed in the build. See: https://github.com/krb5/krb5/pull/1564.
> -    # vendored: https://github.com/krb5/krb5/commit/76d5e90c8a686235b27c6b3934f8295a9c619e5e
> -    ./add-libkrb5support-to-gssrpc-library-dependencies.patch

This file should be deleted.
