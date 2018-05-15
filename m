From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Remove crossConfig and add strictDeps
Date: Tue, 15 May 2018 11:39:07 +0000
Message-ID: <40529.rc188254707@nixpkgs.nixlore.dev>
In-Reply-To: <40529.patch.330ca731e88e@nixpkgs.nixlore.dev>
References: <40529@nixpkgs.nixlore.dev> <40529.patch.330ca731e88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40529#discussion_r188254707
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -177,6 +178,8 @@ rec {
>            userHook = config.stdenv.userHook or null;
>            __ignoreNulls = true;
>  
> +          inherit strictDeps;

This bloats every derivation with a yet another extra field and makes `mkDerivation` slower. This is explicitly discouraged.
