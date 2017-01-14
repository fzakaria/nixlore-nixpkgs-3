From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 01:17:18 +0000
Message-ID: <21268.rc96103124@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96102286@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96102286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96103124
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -90,7 +94,6 @@ rec {
>                      name = name + "-" + cross.config;
>                      nativeBuildInputs = nativeBuildInputsDrvs
>                        ++ nativeInputsFromBuildInputs
> -                      ++ [ gccCross binutilsCross ]

I think those should be gotten from the stdenv?
