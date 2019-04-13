From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: fix Darwin support
Date: Sat, 13 Apr 2019 22:42:27 +0000
Message-ID: <59385.rc275134908@nixpkgs.nixlore.dev>
In-Reply-To: <59385.rc275124328@nixpkgs.nixlore.dev>
References: <59385@nixpkgs.nixlore.dev> <59385.rc275124328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59385#discussion_r275134908
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook/default.nix b/pkgs/tools/text/mdbook/default.nix
> @@ -15,15 +15,17 @@ rustPlatform.buildRustPackage rec {
>  
>    buildInputs = stdenv.lib.optionals stdenv.isDarwin [ CoreServices ];
>  
> +  # FIXME: Use impure version of CoreFoundation because of missing symbols.
> +  #   Undefined symbols for architecture x86_64: "_CFURLResourceIsReachable"

I just dug into this and the store path for `darwin.cf-private` actually contains a Nix-built copy of CoreFoundation instead of a symlink to the system CoreFoundation.

```
> exa --tree (nix path-info nixpkgs.darwin.cf-private)
/nix/store/28j21gvjwmsrwyh7xn60h4fmwqs5b5fi-swift-corefoundation-private/
├── Library/
│  └── Frameworks/
│     └── CoreFoundation.framework/
│        ├── CoreFoundation -> Versions/Current/CoreFoundation
│        ├── Headers -> Versions/Current/Headers
│        ├── Modules -> Versions/Current/Modules
│        └── Versions/
│           ├── A/
│           │  ├── CoreFoundation*
│           │  ├── Headers/
│           │  │  ├── …
│           │  ├── Modules/
│           │  │  └── module.modulemap
│           │  └── PrivateHeaders/
│           └── Current -> A
└── nix-support/
   └── setup-hook
```
