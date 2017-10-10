From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rust 1.20.0
Date: Tue, 10 Oct 2017 18:51:15 +0000
Message-ID: <30088.rc143820060@nixpkgs.nixlore.dev>
In-Reply-To: <30088.rc143693586@nixpkgs.nixlore.dev>
References: <30088@nixpkgs.nixlore.dev> <30088.rc143693586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30088#discussion_r143820060
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-series/default.nix b/pkgs/development/tools/git-series/default.nix
> @@ -13,14 +13,24 @@ buildRustPackage rec {
> [...]
> +  cargoDepsHook = ''
> +    (
> +      cd ${name}-src
> +      # see https://github.com/git-series/git-series/pull/56
> +      patch -p1 < ${fetchpatch {
> +        url = "https://github.com/Mic92/git-series/commit/3aa30a47d74ebf90b444dccdf8c153f07f119483.patch";
> +        sha256 = "06v8br9skvy75kcw2zgbswxyk82sqzc8smkbqpzmivxlc2i9rnh0";
> +      }}

This issue is how it's currently composed. Right now the same src is passed to both fetchDeps() (aka cargofetch) and the parent stdenv.mkDerivation(). The phases we are talking about are only happening in the context of the stdenv.mkDerivation realization.
