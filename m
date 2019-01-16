From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk: 8.191 -> 8.201; no longer depend on requireFile
Date: Wed, 16 Jan 2019 12:48:08 +0000
Message-ID: <54044.rc248267323@nixpkgs.nixlore.dev>
In-Reply-To: <54044.patch.1dc706f0601c@nixpkgs.nixlore.dev>
References: <54044@nixpkgs.nixlore.dev> <54044.patch.1dc706f0601c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54044#discussion_r248267323
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
> @@ -67,19 +77,23 @@ let
>  
>  in
>  
> +assert architectures ? ${stdenv.hostPlatform.system};

can we just check whether `${stdenv.hostPlatform.system}` appears in `sha256`, instead of also introducing `architectures`?
