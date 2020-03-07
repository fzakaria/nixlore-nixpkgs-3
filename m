From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] dhall-nix: Fix build
Date: Sat, 07 Mar 2020 14:09:57 +0000
Message-ID: <81970.rc389257247@nixpkgs.nixlore.dev>
In-Reply-To: <81970.patch.680f15a5446e@nixpkgs.nixlore.dev>
References: <81970@nixpkgs.nixlore.dev> <81970.patch.680f15a5446e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81970#discussion_r389257247
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1051,22 +1051,14 @@ self: super: {
> [...]
> +    dontCheck (super.dhall_1_29_0.overrideScope (self: super: {
>        prettyprinter = self.prettyprinter_1_6_0;
> -      prettyprinter-ansi-terminal =
> -        self.prettyprinter-ansi-terminal.override {
> -          prettyprinter = self.prettyprinter_1_6_0;
> -        };
> -    });
> +    }));

Thanks for cleaning this up.

I didn't realize that `overrideScope` was the tool to use here, but after seeing this example, I'll try to use it when appropriate!
