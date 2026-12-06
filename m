From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git,chameleon-gnupg}: update
Date: Sun, 06 Dec 2026 13:12:13 +0000
Message-ID: <598119.rc4816908818@nixpkgs.nixlore.dev>
In-Reply-To: <598119.patch.1e574aac436c@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.patch.1e574aac436c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4816908818
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206131213.pIYArkXZgEKs_QXnzEiMVqqZPOc5ZKb2Gtvime55xlg@z>

> diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
> @@ -40,7 +40,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      aws-lc
>      openssl
>      sqlite
> -    nettle
> +  ];
> +
> +  # dev-dependencies force crypto-nettle for tests
> +  checkInputs = [ nettle ];

Similarly here, the comment is relevant only to `nettle`, not to all of the `checkInputs`. Please split it:

```suggestion
  checkInputs = [
    # dev-dependencies force crypto-nettle for tests
    nettle
  ];
```
