From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: make compiler usable for cross compiles
Date: Sun, 11 Nov 2018 22:12:32 +0000
Message-ID: <50223.rc232506815@nixpkgs.nixlore.dev>
In-Reply-To: <50223.rc232504243@nixpkgs.nixlore.dev>
References: <50223@nixpkgs.nixlore.dev> <50223.rc232504243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50223#discussion_r232506815
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
> @@ -133,12 +133,12 @@ stdenv.mkDerivation rec {
>  
>    GOOS = if stdenv.isDarwin then "darwin" else "linux";
>    GOARCH = if stdenv.isDarwin then "amd64"
> -           else if stdenv.targetPlatform.isi686 then "386"

Makes sense, but that restructuring that Matt wrote (the "switch-case") is also a good idea.
