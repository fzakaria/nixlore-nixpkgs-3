From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenvs: Distinguish between `extraBuildInputs` and `extraNativeBuildInputs`
Date: Tue, 15 Aug 2017 21:24:34 +0000
Message-ID: <28304.rc133307880@nixpkgs.nixlore.dev>
In-Reply-To: <28304.patch.eeabf85780e7@nixpkgs.nixlore.dev>
References: <28304@nixpkgs.nixlore.dev> <28304.patch.eeabf85780e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28304#discussion_r133307880
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -41,7 +42,7 @@ let lib = import ../../../lib; in lib.makeOverridable (
>  }:
>  
>  let
> -  defaultNativeBuildInputs = extraBuildInputs ++

N.B. It's because of this mismatch that I blanket-rename the arguments in the stdenvs other than Darwin's.
