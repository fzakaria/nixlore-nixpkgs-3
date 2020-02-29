From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hookup: fix build
Date: Sat, 29 Feb 2020 15:28:08 +0000
Message-ID: <81322.rc386035158@nixpkgs.nixlore.dev>
In-Reply-To: <81322.rc386002605@nixpkgs.nixlore.dev>
References: <81322@nixpkgs.nixlore.dev> <81322.rc386002605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81322#discussion_r386035158
X-GitHub-Login: cdepillabout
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

> glguy usually fixes things as soon as i ask him

Ah, okay, so do you recommend we wait until a new version of hookup has been released?
