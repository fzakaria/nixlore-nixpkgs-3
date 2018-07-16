From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: cleanup darwin bootstrapping
Date: Mon, 16 Jul 2018 18:33:52 +0000
Message-ID: <43561.rc202780393@nixpkgs.nixlore.dev>
In-Reply-To: <43561.rc202753452@nixpkgs.nixlore.dev>
References: <43561@nixpkgs.nixlore.dev> <43561.rc202753452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43561#discussion_r202780393
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -188,7 +188,15 @@ in rec {
>    };
>  
>    stage1 = prevStage: let
> -    persistent = _: super: { python = super.python.override { configd = null; }; };
> +    persistent = self: super: with prevStage; {
> +      cmake = super.cmake.override {

I don't fully understand what buildPackages implies in this context.
