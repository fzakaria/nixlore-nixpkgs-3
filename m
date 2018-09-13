From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxnd, libndtypes: refactor add support for darwin
Date: Thu, 13 Sep 2018 19:13:34 +0000
Message-ID: <46578.rc217502076@nixpkgs.nixlore.dev>
In-Reply-To: <46578.patch.96668812f352@nixpkgs.nixlore.dev>
References: <46578@nixpkgs.nixlore.dev> <46578.patch.96668812f352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46578#discussion_r217502076
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libndtypes/default.nix b/pkgs/development/libraries/libndtypes/default.nix
> @@ -14,12 +14,14 @@ stdenv.mkDerivation rec {
>      sha256 = "0dpvv13mrid8l5zkjlz18qvirz3nr0v98agx9bcvkqbiahlfgjli";
>    };
>  
> -  makeFlags = [ "CONFIGURE_LDFLAGS='-shared'" ];
> +  # Override linker with cc (symlink to either gcc or clang)
> +  # Library expects to use cc for linking
> +  configureFlags = [ "LD=cc" ];

`${stdenv.cc.targetPrefix}cc` instead of `cc`, for sake of cross
