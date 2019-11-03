From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tweak cross-compilation of some netbsd stuff
Date: Sun, 03 Nov 2019 01:43:20 +0000
Message-ID: <72639.rc341832126@nixpkgs.nixlore.dev>
In-Reply-To: <72639.patch.8e912bcb30c2@nixpkgs.nixlore.dev>
References: <72639@nixpkgs.nixlore.dev> <72639.patch.8e912bcb30c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72639#discussion_r341832126
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -211,16 +215,17 @@ let
>      version = "8.0";
>      nativeBuildInputs = [ ];
>      propagatedBuildInputs = [ compat ];
> +    buildInputs = [ stdenv.cc ];

I don't think this is needed?
