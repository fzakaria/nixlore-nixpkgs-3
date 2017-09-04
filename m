From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: add gccStdenv for darwin
Date: Mon, 04 Sep 2017 15:46:05 +0000
Message-ID: <28889.rc136845974@nixpkgs.nixlore.dev>
In-Reply-To: <28889.patch.a5168fe4570a@nixpkgs.nixlore.dev>
References: <28889@nixpkgs.nixlore.dev> <28889.patch.a5168fe4570a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28889#discussion_r136845974
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5322,6 +5322,13 @@ with pkgs;
>    gcc = gcc6;
>    gcc-unwrapped = gcc.cc;
>  
> +  gccStdenv = if (!stdenv.isDarwin) then stdenv else stdenv.override {
> +    allowedRequisites = null;
> +    cc = gcc;
> +    # Include unwrapped binaries like AS, etc. and remove libcxx/libcxxabi

Wouldn't `as` and friends be from binutils?
