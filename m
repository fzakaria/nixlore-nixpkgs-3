From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.snap-server: patch for network >= 3.0
Date: Thu, 19 Dec 2019 07:49:08 +0000
Message-ID: <75882.rc359724099@nixpkgs.nixlore.dev>
In-Reply-To: <75882.patch.f8a4352aec46@nixpkgs.nixlore.dev>
References: <75882@nixpkgs.nixlore.dev> <75882.patch.f8a4352aec46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75882#discussion_r359724099
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1327,4 +1327,17 @@ self: super: {
> [...]
> +  # apply patches from https://github.com/snapframework/snap-server/pull/126
> +  # manually until they are accepted upstream
> +  snap-server = overrideCabal super.snap-server (drv: {
> +    patches = [(pkgs.fetchpatch {
> +      url = https://github.com/snapframework/snap-server/pull/126/commits/4338fe15d68e11e3c7fd0f9862f818864adc1d45.patch;
> +      sha256 = "1nlw9lckm3flzkmhkzwc7zxhdh9ns33w8p8ds8nf574nqr5cr8bv";
> +    })
> +    (pkgs.fetchpatch {

```suggestion
    # prefer fdSocket over unsafeFdSocket
    (pkgs.fetchpatch {
```
