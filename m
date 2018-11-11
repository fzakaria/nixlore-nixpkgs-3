From: "ryan4729" <ryan4729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: make compiler usable for cross compiles
Date: Sun, 11 Nov 2018 21:07:26 +0000
Message-ID: <50223.rc232504415@nixpkgs.nixlore.dev>
In-Reply-To: <50223.rc232504243@nixpkgs.nixlore.dev>
References: <50223@nixpkgs.nixlore.dev> <50223.rc232504243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50223#discussion_r232504415
X-GitHub-Login: ryan4729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
> @@ -133,12 +133,12 @@ stdenv.mkDerivation rec {
>  
>    GOOS = if stdenv.isDarwin then "darwin" else "linux";
>    GOARCH = if stdenv.isDarwin then "amd64"
> -           else if stdenv.targetPlatform.isi686 then "386"

The go compiler, after it's built, is able to produce code for any platform by changing those environment variables. So you'd set those appropriately for the host platform when doing a cross compile of a go package like terraform. But when building the go compiler itself, setting it to anything other than the build platform results in "invalid instruction" build errors.
