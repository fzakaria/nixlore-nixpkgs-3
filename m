From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apery: fix build by using material evaluator
Date: Wed, 16 Dec 2026 19:32:47 +0000
Message-ID: <603340.rc4951959220@nixpkgs.nixlore.dev>
In-Reply-To: <603340.patch.6b1d6324a61a@nixpkgs.nixlore.dev>
References: <603340@nixpkgs.nixlore.dev> <603340.patch.6b1d6324a61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603340#discussion_r4951959220
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apery/package.nix b/pkgs/by-name/ap/apery/package.nix
> @@ -16,10 +16,18 @@ rustPlatform.buildRustPackage {
>      repo = "apery_rust";
>      rev = "8e64bc427bff033a38f1b60b9013ad2d62f88db7";
>      hash = "sha256-Y8IBZISutXNgbuc7/qhNoiwYDCP6M9ukhu48t3oZM18=";
> -    # The submodule includes evaluation files for the installCheckPhase
> -    fetchSubmodules = true;

```console
> nix build .#apery.src --no-link
> nix build .#apery.src --no-link --rebuild
error: hash mismatch in fixed-output derivation '/nix/store/z6rks71yf30k91aq5wh9byy39qgmrd3d-source.drv':
         specified: sha256-Y8IBZISutXNgbuc7/qhNoiwYDCP6M9ukhu48t3oZM18=
            got:    sha256-r1+Pjy0RtmdO6SV0gJAMCZF3tN4I9mRcgHfWyN0KWgk=
```

Did you rehash src and check the `installCheckPhase` after this change?
Changing fetchSubmodules requires to rehash.
