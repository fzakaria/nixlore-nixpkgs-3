From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: cleanup darwin bootstrapping
Date: Mon, 16 Jul 2018 22:12:54 +0000
Message-ID: <43561.rc202841336@nixpkgs.nixlore.dev>
In-Reply-To: <43561.rc202753452@nixpkgs.nixlore.dev>
References: <43561@nixpkgs.nixlore.dev> <43561.rc202753452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43561#discussion_r202841336
X-GitHub-Login: Ericson2314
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

This is fine @matthewbauer because the bootstrapping is explicitly native. We don't need to worry about persisting things with a target platform in the final stage, as if the host platform changes stdenv overrides are already chucked out. `cmake` has no target platform, and this is also an early stage platform, so we are good.
