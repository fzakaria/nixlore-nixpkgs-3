From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hookup: fix build
Date: Sat, 29 Feb 2020 10:23:10 +0000
Message-ID: <81322.rc386018276@nixpkgs.nixlore.dev>
In-Reply-To: <81322.patch.a7cb7899df2c@nixpkgs.nixlore.dev>
References: <81322@nixpkgs.nixlore.dev> <81322.patch.a7cb7899df2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81322#discussion_r386018276
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1273,6 +1273,11 @@ self: super: {
>    # Support recent versions of fast-logger.
>    spacecookie = doJailbreak super.spacecookie;
>  
> +  # 2020-02-28 this was broken and is needed by glirc -- Kiwi
> +  hookup = doJailbreak (super.hookup.override {
> +    network = self.network_3_0_1_1;
> +  });

The "jailbreak" suffices to fix the build. You don't need to pass the older version of `network` after jailbreaking the constraint.

```suggestion
  hookup = doJailbreak super.hookup;
```
