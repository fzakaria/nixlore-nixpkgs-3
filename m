From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Tue, 21 Nov 2017 12:11:16 +0000
Message-ID: <30882.rc152256452@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r152256452
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
> @@ -10,8 +10,9 @@ stdenv.mkDerivation rec {
>    };
>  
>    buildInputs = [ bison ];
> +  nativeBuildInputs = [ m4 buildPackages.stdenv.cc ];
>  
> -  propagatedBuildInputs = [ m4 ];
> +  nativePropagatedBuildInputs = [ m4 ];

Typo: it should be `propagatedNativeBuildInputs`.
