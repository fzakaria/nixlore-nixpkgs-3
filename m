From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Tue, 14 Apr 2020 03:19:55 +0000
Message-ID: <85189.rc407842582@nixpkgs.nixlore.dev>
In-Reply-To: <85189.rc407842432@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev> <85189.rc407842432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#discussion_r407842582
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -178,9 +178,9 @@ stdenv.mkDerivation ({
> 
>      BINDGEN_CFLAGS="$(< ${stdenv.cc}/nix-support/libc-cflags) \

that is the pre-substituted values since we don't know the actual values at evaluation
