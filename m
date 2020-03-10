From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: do not strip modSha256 from derivation
Date: Tue, 10 Mar 2020 21:34:16 +0000
Message-ID: <82027.rc390624718@nixpkgs.nixlore.dev>
In-Reply-To: <82027.rc389922629@nixpkgs.nixlore.dev>
References: <82027@nixpkgs.nixlore.dev> <82027.rc389922629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82027#discussion_r390624718
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -37,7 +37,7 @@
>  with builtins;
>  
>  let
> -  args = removeAttrs args' [ "overrideModAttrs" "modSha256" "disabled" ];
> +  args = removeAttrs args' [ "overrideModAttrs" "disabled" ];

In general I like the idea of hiding as much as possible from the builder, but in this particular case the builder already has exposure to the entire vendor directory -- so there's no leak in abstraction by having it also exposed to the hash of the vendor directory.

Consider the case of [tflint](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/analysis/tflint/default.nix).  When we build this, it has `export GOPROXY=file:///nix/store/kybkgvsda931y2z1d39k4gy507x1ia9g-tflint-0.15.0-go-modules` set in the builder, so there's no extra dependency leakage to the builder if we also tell it that the `modSha256` of that particular directory happens to be `1qa7qfxpc43n9xyyfcd24d17g4fdcffkd57ny078ja219x13kay3`:
```
$ nix-hash --type sha256 --base32 /nix/store/kybkgvsda931y2z1d39k4gy507x1ia9g-tflint-0.15.0-go-modules
1qa7qfxpc43n9xyyfcd24d17g4fdcffkd57ny078ja219x13kay3
```
---

All that said, we actually don't need to expose this to the build for the `nixpkgs-update` use case.  The bot is currently using `nix eval -f . pkgs.<attr>.drvAttrs.<query>`, which won't work with passthru, but we can easily update it to make a query like `nix eval -f . <attr>.<query>`, which *does* work with passthru, so I've updated the commit accordingly.
